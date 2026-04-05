#!/usr/bin/env python3
"""
Export Hugging Face MobileViTV2 (ImageNet-1k) to TensorFlow Lite for the Flutter app.

Important correction vs. a common mistake
----------------------------------------
The checkpoint ``apple/mobilevitv2-1.0-imagenet1k-256`` is **image classification**
pretraining. Use::

    MobileViTV2ForImageClassification

**Not** ``MobileViTV2ForSemanticSegmentation`` — that API is for dense segmentation
masks (logits shape batch x num_labels x H x W), which does not match this checkpoint.

Reference (image load + processor + model forward), aligned with Hugging Face::

    import httpx
    from io import BytesIO
    import torch
    from PIL import Image
    from transformers import AutoImageProcessor, MobileViTV2ForImageClassification

    url = "http://images.cocodataset.org/val2017/000000039769.jpg"
    with httpx.stream("GET", url) as response:
        image = Image.open(BytesIO(response.read())).convert("RGB")

    model_id = "apple/mobilevitv2-1.0-imagenet1k-256"
    image_processor = AutoImageProcessor.from_pretrained(model_id)
    model = MobileViTV2ForImageClassification.from_pretrained(model_id)

    inputs = image_processor(images=image, return_tensors="pt")

    with torch.no_grad():
        outputs = model(**inputs)

    # Classification: logits shape (batch_size, num_labels) with num_labels=1000
    logits = outputs.logits

This script replaces the 1000-way head with a **1-logit** head + **sigmoid**, so the
TFLite model outputs a single float in [0, 1] (a **placeholder risk proxy** until you
fine-tune on labeled data). That matches ``MobileViTRiskService`` in Flutter.

Pipeline: PyTorch -> ONNX -> TensorFlow SavedModel (onnx2tf) -> float32 TFLite.

Usage (from repo root)::

    python3 -m venv .venv-export && source .venv-export/bin/activate
    pip install -r scripts/requirements-export.txt
    python scripts/export_mobilevit_risk_tflite.py

Optional: verify against a URL image::

    python scripts/export_mobilevit_risk_tflite.py --verify-url "http://images.cocodataset.org/val2017/000000039769.jpg"
"""

from __future__ import annotations

import argparse
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn
from PIL import Image
from transformers import AutoImageProcessor, MobileViTV2ForImageClassification


REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_OUT = REPO_ROOT / "assets" / "models" / "mobilevit_risk.tflite"
DEFAULT_HF_MODEL = "apple/mobilevitv2-1.0-imagenet1k-256"


class RiskSigmoidWrapper(nn.Module):
    """pixel_values -> sigmoid(linear(pool)), shape (N, 1) in [0, 1]."""

    def __init__(self, base: MobileViTV2ForImageClassification):
        super().__init__()
        self.base = base

    def forward(self, pixel_values: torch.Tensor) -> torch.Tensor:
        out = self.base(pixel_values=pixel_values)
        return torch.sigmoid(out.logits)


def export_onnx(
    model: nn.Module,
    dummy: torch.Tensor,
    onnx_path: Path,
    opset: int,
) -> None:
    model.eval()
    # Fixed batch=1 keeps onnx2tf / TFLite conversion predictable (matches Flutter usage).
    torch.onnx.export(
        model,
        (dummy,),
        str(onnx_path),
        input_names=["pixel_values"],
        output_names=["risk"],
        opset_version=opset,
        do_constant_folding=True,
    )


def simplify_onnx(onnx_in: Path, onnx_out: Path) -> bool:
    try:
        import onnx
        from onnxsim import simplify

        m = onnx.load(str(onnx_in))
        m_simp, check = simplify(m)
        if not check:
            return False
        onnx.save(m_simp, str(onnx_out))
        return True
    except Exception as e:
        print(f"onnxsim skipped ({e}); using raw ONNX.")
        return False


def onnx_to_saved_model(onnx_path: Path, saved_model_dir: Path) -> None:
    # onnx2tf: https://github.com/PINTO0309/onnx2tf
    cmd = [
        sys.executable,
        "-m",
        "onnx2tf",
        "-i",
        str(onnx_path),
        "-o",
        str(saved_model_dir),
    ]
    print("Running:", " ".join(cmd))
    subprocess.run(cmd, check=True)


def saved_model_to_tflite(saved_model_dir: Path, tflite_path: Path) -> None:
    import tensorflow as tf

    converter = tf.lite.TFLiteConverter.from_saved_model(str(saved_model_dir))
    converter.optimizations = []
    tflite_bytes = converter.convert()
    tflite_path.parent.mkdir(parents=True, exist_ok=True)
    tflite_path.write_bytes(tflite_bytes)
    print(f"Wrote {tflite_path} ({len(tflite_bytes)} bytes)")


def verify_tflite(
    tflite_path: Path,
    pixel_values: np.ndarray,
    torch_ref: float,
) -> None:
    import tensorflow as tf

    interp = tf.lite.Interpreter(model_path=str(tflite_path))
    interp.allocate_tensors()
    tin = interp.get_input_details()[0]
    tout = interp.get_output_details()[0]

    x = pixel_values.astype(np.float32)
    if list(tin["shape"]) == [1, 3, 256, 256]:
        pass
    else:
        # onnx2tf may transpose to NHWC
        if tin["shape"][-1] == 3:
            x = np.transpose(x, (0, 2, 3, 1))

    interp.set_tensor(tin["index"], x)
    interp.invoke()
    y = interp.get_tensor(tout["index"])
    tf_val = float(np.array(y).reshape(-1)[0])
    print(f"PyTorch risk (sigmoid): {torch_ref:.6f}")
    print(f"TFLite risk:           {tf_val:.6f}")


def build_model(hf_model: str) -> tuple[RiskSigmoidWrapper, AutoImageProcessor]:
    base = MobileViTV2ForImageClassification.from_pretrained(hf_model)
    in_features = base.classifier.in_features
    base.classifier = nn.Linear(in_features, 1)
    nn.init.normal_(base.classifier.weight, std=0.01)
    nn.init.zeros_(base.classifier.bias)
    wrapped = RiskSigmoidWrapper(base)
    processor = AutoImageProcessor.from_pretrained(hf_model)
    return wrapped, processor


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--hf-model",
        default=DEFAULT_HF_MODEL,
        help="Hugging Face model id (ImageNet-1k MobileViTV2).",
    )
    parser.add_argument(
        "--out",
        type=Path,
        default=DEFAULT_OUT,
        help="Output .tflite path.",
    )
    parser.add_argument("--onnx-opset", type=int, default=17)
    parser.add_argument(
        "--verify-url",
        default=None,
        help="Optional image URL (httpx) to compare PyTorch vs TFLite output.",
    )
    parser.add_argument(
        "--keep-temp",
        action="store_true",
        help="Print temp dir path and do not delete (debug).",
    )
    args = parser.parse_args()

    model, processor = build_model(args.hf_model)
    dummy = torch.randn(1, 3, 256, 256, dtype=torch.float32)

    tmp = Path(tempfile.mkdtemp(prefix="mobilevit_export_"))
    try:
        onnx_raw = tmp / "mobilevit_risk_raw.onnx"
        onnx_sim = tmp / "mobilevit_risk_simp.onnx"
        saved = tmp / "saved_model"

        print("Exporting ONNX…")
        export_onnx(model, dummy, onnx_raw, args.onnx_opset)
        print("Simplifying ONNX…")
        onnx_for_tf = onnx_sim if simplify_onnx(onnx_raw, onnx_sim) else onnx_raw
        print("Converting ONNX -> TensorFlow SavedModel…")
        onnx_to_saved_model(onnx_for_tf, saved)
        print("Converting SavedModel -> TFLite…")
        saved_model_to_tflite(saved, args.out)

        if args.verify_url:
            import httpx
            from io import BytesIO

            with httpx.stream("GET", args.verify_url, follow_redirects=True) as r:
                r.raise_for_status()
                image = Image.open(BytesIO(r.read())).convert("RGB")
            inputs = processor(images=image, return_tensors="pt")
            pv = inputs["pixel_values"]
            with torch.no_grad():
                ref = float(model(pv).reshape(-1)[0].item())
            verify_tflite(args.out, pv.numpy(), ref)
    finally:
        if args.keep_temp:
            print(f"Temp dir: {tmp}")
        else:
            shutil.rmtree(tmp, ignore_errors=True)

    print("\nNext: flutter pub get && flutter run")
    print(f"Model written to: {args.out}")


if __name__ == "__main__":
    main()
