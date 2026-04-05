import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';
import 'package:tanuh_poc/src/services/mobilevit_risk_service.dart';

/// Weights for merging questionnaire risk with on-device MobileViT v2 (TFLite) image risk.
const double _kFormWeight = 0.42;
const double _kImageWeight = 0.58;

/// Score at or above this value is reported as High risk (0–100 scale).
const int kFormOneHighRiskThreshold = 60;

/// Inputs needed to score Form-1 without UI types (ReactiveForms, etc.).
class FormOneRiskInputs {
  const FormOneRiskInputs({
    required this.age,
    required this.gender,
    required this.cigaretteBidi,
    required this.smokelessTobacco,
    required this.arecaNut,
    required this.alcohol,
    required this.alcoholFrequencyDays,
  });

  final int age;
  final Gender gender;
  final HabitStatus cigaretteBidi;
  final HabitStatus smokelessTobacco;
  final HabitStatus arecaNut;
  final HabitStatus alcohol;
  /// Effective days per week (0–7); use 0 when alcohol is [HabitStatus.never].
  final int alcoholFrequencyDays;
}

/// Maps each habit to a 0–1 intensity, then scales to 0–100 with age and alcohol frequency.
int computeFormRiskScore(FormOneRiskInputs f) {
  double habitUnit(HabitStatus h) {
    switch (h) {
      case HabitStatus.never:
        return 0;
      case HabitStatus.past:
        return 0.45;
      case HabitStatus.current:
        return 1.0;
    }
  }

  final habits = habitUnit(f.cigaretteBidi) +
      habitUnit(f.smokelessTobacco) +
      habitUnit(f.arecaNut) +
      habitUnit(f.alcohol);

  // Up to 4 "full" habits → normalize habit block to 0–70.
  final habitPart = (habits / 4.0) * 70.0;

  // Alcohol frequency when user reports any alcohol use (0–7 days → 0–20 points).
  final freqPart = f.alcohol == HabitStatus.never
      ? 0.0
      : (f.alcoholFrequencyDays.clamp(0, 7) / 7.0) * 20.0;

  // Mild age gradient for screening UX (caps at 10 pts).
  final agePart = (f.age.clamp(0, 120) / 120.0) * 10.0;

  final raw = habitPart + freqPart + agePart;
  return raw.round().clamp(0, 100);
}

/// Combined Form-1 + MobileViTV2 (TFLite) risk: [imagePaths] must be non-empty (Form-1 uses 8).
Future<(int score, String level, String message)> evaluateFormOneCombinedRisk({
  required FormOneRiskInputs form,
  required List<String> imagePaths,
}) async {
  if (imagePaths.isEmpty) {
    throw ArgumentError('imagePaths must not be empty');
  }

  final formScore = computeFormRiskScore(form);
  int imageScore;
  var imageDetail =
      'MobileViT v2 image model (TFLite): mean score over ${imagePaths.length} photos.';

  try {
    imageScore = await MobileViTRiskService.instance.scoreImages(imagePaths);
  } on RiskModelUnavailableException {
    imageScore = 30 + Random().nextInt(66);
    imageDetail = 'Image model unavailable (web, missing asset, or load error). '
        'Using placeholder image score for the ${_kImageWeight * 100}% vision term.';
  } catch (e, st) {
    debugPrint('FormOneCombinedRisk: TFLite inference failed: $e\n$st');
    imageScore = 30 + Random().nextInt(66);
    imageDetail = 'Image model error: $e. Using placeholder for vision term.';
  }

  final combined = (_kFormWeight * formScore + _kImageWeight * imageScore)
      .round()
      .clamp(0, 100);
  final level = combined >= kFormOneHighRiskThreshold ? 'High' : 'Low';

  final message = StringBuffer()
    ..writeln(
      'Combined risk (${(_kFormWeight * 100).round()}% questionnaire, '
      '${(_kImageWeight * 100).round()}% images): $combined/100.',
    )
    ..writeln('Questionnaire score: $formScore/100. $imageDetail')
    ..writeln('Image mean score: $imageScore/100.');

  return (combined, level, message.toString().trim());
}
