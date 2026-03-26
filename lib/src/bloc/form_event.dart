import 'package:equatable/equatable.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';

sealed class FormEvent extends Equatable {
  const FormEvent();

  @override
  List<Object?> get props => [];
}

final class LoadEntriesRequested extends FormEvent {
  const LoadEntriesRequested();
}

final class AddFormEntryRequested extends FormEvent {
  const AddFormEntryRequested({
    required this.name,
    required this.age,
    required this.gender,
    required this.state,
    required this.district,
    required this.cigaretteBidi,
    required this.smokelessTobacco,
    required this.arecaNut,
    required this.alcohol,
    this.alcoholFrequency,
    this.imagePaths = const [],
    this.riskScore,
    this.riskLevel,
  });

  final String name;
  final int age;
  final Gender gender;
  final String state;
  final String district;
  final HabitStatus cigaretteBidi;
  final HabitStatus smokelessTobacco;
  final HabitStatus arecaNut;
  final HabitStatus alcohol;
  final int? alcoholFrequency;
  final List<String> imagePaths;
  final int? riskScore;
  final String? riskLevel;

  @override
  List<Object?> get props => [
        name,
        age,
        gender,
        state,
        district,
        cigaretteBidi,
        smokelessTobacco,
        arecaNut,
        alcohol,
        alcoholFrequency,
        imagePaths,
        riskScore,
        riskLevel,
      ];
}

final class AddFormTwoEntryRequested extends FormEvent {
  const AddFormTwoEntryRequested({
    required this.age,
    required this.ageAtFirstPeriod,
    required this.irregularPeriods,
    this.ageAtFirstChildbirth,
    required this.breastfeedingHistory,
    required this.familyHistory,
    required this.ethnicity,
    required this.riskScore,
    required this.riskLevel,
  });

  final int age;
  final int ageAtFirstPeriod;
  final bool irregularPeriods;
  final int? ageAtFirstChildbirth;
  final String breastfeedingHistory;
  final bool familyHistory;
  final String ethnicity;
  final int riskScore;
  final String riskLevel;

  @override
  List<Object?> get props => [
        age,
        ageAtFirstPeriod,
        irregularPeriods,
        ageAtFirstChildbirth,
        breastfeedingHistory,
        familyHistory,
        ethnicity,
        riskScore,
        riskLevel,
      ];
}

final class AddFormThreeEntryRequested extends FormEvent {
  const AddFormThreeEntryRequested({
    required this.answers,
    required this.totalScore,
    required this.severity,
  });

  final List<int> answers;
  final int totalScore;
  final String severity;

  @override
  List<Object?> get props => [answers, totalScore, severity];
}

final class SyncEntriesRequested extends FormEvent {
  const SyncEntriesRequested();
}
