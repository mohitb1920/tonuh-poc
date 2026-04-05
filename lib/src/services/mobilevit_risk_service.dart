import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

/// Thrown when the TFLite asset is missing, unsupported platform (e.g. web), or load fails.
class RiskModelUnavailableException implements Exception {
  @override
  String toString() => 'Risk model not available';
}

/// Runs a bundled TensorFlow Lite image model on device and averages scores across photos.
///
/// Default asset [assetPath] is a **MobileNet V2 quantized** classifier (CPU-friendly).
/// Replace that file with your own **`scripts/export_mobilevit_risk_tflite.py`** export to use
/// a true MobileViTV2 risk head. Inputs: 4D float32 or uint8, NHWC `[1,H,W,3]` or NCHW
/// `[1,3,H,W]`. Outputs: regression, two-class, or multi-class logits (see [_readOutputScore]).
class MobileViTRiskService {
  MobileViTRiskService._();
  static final MobileViTRiskService instance = MobileViTRiskService._();

  static const String assetPath = 'assets/models/mobilevit_risk.tflite';

  Interpreter? _interpreter;
  bool _loadFailed = false;

  Future<Interpreter?> _getInterpreter() async {
    if (kIsWeb) {
      return null;
    }
    if (_interpreter != null) {
      return _interpreter;
    }
    if (_loadFailed) {
      return null;
    }
    try {
      _interpreter = await Interpreter.fromAsset(assetPath);
    } catch (e, st) {
      debugPrint('MobileViTRiskService: could not load $assetPath: $e\n$st');
      _loadFailed = true;
      return null;
    }
    return _interpreter;
  }

  /// Mean risk score in \[0, 100\] across [imagePaths].
  Future<int> scoreImages(List<String> imagePaths) async {
    final interpreter = await _getInterpreter();
    if (interpreter == null) {
      throw RiskModelUnavailableException();
    }
    if (imagePaths.isEmpty) {
      throw ArgumentError('imagePaths must not be empty');
    }
    var sum = 0.0;
    for (final path in imagePaths) {
      sum += await _scoreOneFile(interpreter, path);
    }
    return (sum / imagePaths.length).round().clamp(0, 100);
  }

  Future<double> _scoreOneFile(Interpreter interpreter, String path) async {
    final bytes = await File(path).readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw FormatException('Could not decode image: $path');
    }

    final inTensor = interpreter.getInputTensor(0);
    final shape = List<int>.from(inTensor.shape);
    for (final d in shape) {
      if (d <= 0) {
        throw UnsupportedError(
          'Unsupported input shape (dynamic dims?): $shape',
        );
      }
    }

    final layout = _layoutForShape(shape);
    final h = layout.height;
    final w = layout.width;
    final resized = img.copyResize(
      decoded,
      width: w,
      height: h,
      interpolation: img.Interpolation.linear,
    );

    final type = inTensor.type;
    if (type == TensorType.float32) {
      final flat = Float32List(inTensor.numElements());
      _fillFloatInput(flat, resized, layout, imageNetNorm: true);
      interpreter.runInference([flat]);
    } else if (type == TensorType.uint8) {
      final flat = Uint8List(inTensor.numElements());
      _fillUint8Input(flat, resized, layout);
      interpreter.runInference([flat]);
    } else {
      throw UnsupportedError('Unsupported input tensor type: $type');
    }

    return _readOutputScore(interpreter.getOutputTensor(0));
  }

  _Layout _layoutForShape(List<int> s) {
    if (s.length != 4) {
      throw UnsupportedError('Expected 4D input, got shape $s');
    }
    final b = s[0];
    final d1 = s[1];
    final d2 = s[2];
    final d3 = s[3];
    if (b != 1) {
      throw UnsupportedError('Only batch size 1 supported, got $b');
    }
    if (d1 == 3) {
      return _Layout.nchw(h: d2, w: d3);
    }
    if (d3 == 3) {
      return _Layout.nhwc(h: d1, w: d2);
    }
    throw UnsupportedError('Could not infer NCHW vs NHWC for shape $s');
  }

  void _fillFloatInput(
    Float32List flat,
    img.Image resized,
    _Layout layout, {
    required bool imageNetNorm,
  }) {
    const means = [0.485, 0.456, 0.406];
    const stds = [0.229, 0.224, 0.225];
    var i = 0;
    final h = layout.height;
    final w = layout.width;
    if (layout.isNhwc) {
      for (var y = 0; y < h; y++) {
        for (var x = 0; x < w; x++) {
          final p = resized.getPixel(x, y);
          final channels = [
            p.rNormalized.toDouble(),
            p.gNormalized.toDouble(),
            p.bNormalized.toDouble(),
          ];
          for (var c = 0; c < 3; c++) {
            final v = channels[c];
            flat[i++] = imageNetNorm ? (v - means[c]) / stds[c] : v;
          }
        }
      }
    } else {
      for (var c = 0; c < 3; c++) {
        for (var y = 0; y < h; y++) {
          for (var x = 0; x < w; x++) {
            final p = resized.getPixel(x, y);
            final v = [p.rNormalized, p.gNormalized, p.bNormalized][c]
                .toDouble();
            flat[i++] = imageNetNorm ? (v - means[c]) / stds[c] : v;
          }
        }
      }
    }
  }

  void _fillUint8Input(Uint8List flat, img.Image resized, _Layout layout) {
    var i = 0;
    final h = layout.height;
    final w = layout.width;
    if (layout.isNhwc) {
      for (var y = 0; y < h; y++) {
        for (var x = 0; x < w; x++) {
          final p = resized.getPixel(x, y);
          flat[i++] = p.r.toInt().clamp(0, 255);
          flat[i++] = p.g.toInt().clamp(0, 255);
          flat[i++] = p.b.toInt().clamp(0, 255);
        }
      }
    } else {
      for (var c = 0; c < 3; c++) {
        for (var y = 0; y < h; y++) {
          for (var x = 0; x < w; x++) {
            final p = resized.getPixel(x, y);
            final v = c == 0 ? p.r : (c == 1 ? p.g : p.b);
            flat[i++] = v.toInt().clamp(0, 255);
          }
        }
      }
    }
  }

  double _readOutputScore(Tensor out) {
    final raw = out.data;
    final bd = ByteData.sublistView(raw);
    final n = out.numElements();

    if (out.type == TensorType.float32) {
      if (n == 1) {
        final v = bd.getFloat32(0, Endian.little);
        if (v >= 0 && v <= 1) {
          return v * 100;
        }
        return v.clamp(0, 100);
      }
      if (n == 2) {
        final a = bd.getFloat32(0, Endian.little);
        final b = bd.getFloat32(4, Endian.little);
        final hi = exp(b);
        final lo = exp(a);
        return (hi / (lo + hi + 1e-8)) * 100;
      }
      var mx = 0.0;
      for (var o = 0; o < n; o++) {
        mx = max(mx, bd.getFloat32(o * 4, Endian.little).abs());
      }
      return mx.clamp(0, 100);
    }

    if (out.type == TensorType.uint8 && n == 1) {
      return raw[0].toDouble().clamp(0, 100);
    }

    // Quantized classification heads (e.g. MobileNet V2 int/uint8 logits).
    if (out.type == TensorType.uint8 && n > 1) {
      return _dequantMaxLogitScore(raw, n, out.params);
    }
    if (out.type == TensorType.int8 && n > 1) {
      final zp = out.params.zeroPoint;
      final sc = out.params.scale;
      if (sc == 0) {
        var maxU = 0.0;
        for (var i = 0; i < n; i++) {
          final q = bd.getInt8(i);
          final u = (q + 128) / 255.0;
          if (u > maxU) {
            maxU = u;
          }
        }
        return (maxU * 100).clamp(0, 100);
      }
      var maxD = -double.maxFinite;
      for (var i = 0; i < n; i++) {
        final q = bd.getInt8(i);
        final dq = (q - zp) * sc;
        if (dq > maxD) {
          maxD = dq;
        }
      }
      final t = maxD.clamp(-20.0, 20.0);
      return (100.0 / (1.0 + exp(-t))).clamp(0, 100);
    }

    throw UnsupportedError('Unsupported output type ${out.type} size $n');
  }

  /// Map strongest dequantized logit to a 0–100 score (not calibrated; for UX only).
  double _dequantMaxLogitScore(Uint8List raw, int n, QuantizationParams qp) {
    final zp = qp.zeroPoint;
    final sc = qp.scale;
    if (sc == 0) {
      var mx = 0;
      for (var i = 0; i < raw.length; i++) {
        if (raw[i] > mx) {
          mx = raw[i];
        }
      }
      return (mx / 255.0 * 100).clamp(0, 100);
    }
    var maxD = -double.maxFinite;
    for (var i = 0; i < n; i++) {
      final dq = (raw[i] - zp) * sc;
      if (dq > maxD) {
        maxD = dq;
      }
    }
    final t = maxD.clamp(-20.0, 20.0);
    return (100.0 / (1.0 + exp(-t))).clamp(0, 100);
  }
}

class _Layout {
  _Layout._(this.height, this.width, this.isNhwc);

  factory _Layout.nhwc({required int h, required int w}) =>
      _Layout._(h, w, true);

  factory _Layout.nchw({required int h, required int w}) =>
      _Layout._(h, w, false);

  final int height;
  final int width;
  final bool isNhwc;
}
