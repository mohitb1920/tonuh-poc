import 'package:equatable/equatable.dart';
import 'package:isar/isar.dart';

part 'form_entry.g.dart';

enum Gender { male, female, other }
enum HabitStatus { past, current, never }

@collection
class FormEntryIsar {
  Id id = Isar.autoIncrement;
  late String formType;
  late String name;
  late int age;
  late String gender;
  late String state;
  late String district;
  late String cigaretteBidi;
  late String smokelessTobacco;
  late String arecaNut;
  late String alcohol;
  int? alcoholFrequency;
  List<String> imagePaths = [];
  int? riskScore;
  String? riskLevel;
  int? ageAtFirstPeriod;
  bool? irregularPeriods;
  int? ageAtFirstChildbirth;
  String? breastfeedingHistory;
  bool? familyHistory;
  String? ethnicity;
  List<int> phq9Answers = [];
  int? phq9TotalScore;
  String? phq9Severity;
  late DateTime createdAt;
  bool synced = false;
}

class FormEntry extends Equatable {
  const FormEntry({
    this.id,
    required this.formType,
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
    this.ageAtFirstPeriod,
    this.irregularPeriods,
    this.ageAtFirstChildbirth,
    this.breastfeedingHistory,
    this.familyHistory,
    this.ethnicity,
    this.phq9Answers = const [],
    this.phq9TotalScore,
    this.phq9Severity,
    required this.createdAt,
    this.synced = false,
  });

  final int? id;
  final String formType;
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
  final int? ageAtFirstPeriod;
  final bool? irregularPeriods;
  final int? ageAtFirstChildbirth;
  final String? breastfeedingHistory;
  final bool? familyHistory;
  final String? ethnicity;
  final List<int> phq9Answers;
  final int? phq9TotalScore;
  final String? phq9Severity;
  final DateTime createdAt;
  final bool synced;

  FormEntry copyWith({
    int? id,
    String? formType,
    String? name,
    int? age,
    Gender? gender,
    String? state,
    String? district,
    HabitStatus? cigaretteBidi,
    HabitStatus? smokelessTobacco,
    HabitStatus? arecaNut,
    HabitStatus? alcohol,
    int? alcoholFrequency,
    List<String>? imagePaths,
    int? riskScore,
    String? riskLevel,
    int? ageAtFirstPeriod,
    bool? irregularPeriods,
    int? ageAtFirstChildbirth,
    String? breastfeedingHistory,
    bool? familyHistory,
    String? ethnicity,
    List<int>? phq9Answers,
    int? phq9TotalScore,
    String? phq9Severity,
    DateTime? createdAt,
    bool? synced,
  }) {
    return FormEntry(
      id: id ?? this.id,
      formType: formType ?? this.formType,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      state: state ?? this.state,
      district: district ?? this.district,
      cigaretteBidi: cigaretteBidi ?? this.cigaretteBidi,
      smokelessTobacco: smokelessTobacco ?? this.smokelessTobacco,
      arecaNut: arecaNut ?? this.arecaNut,
      alcohol: alcohol ?? this.alcohol,
      alcoholFrequency: alcoholFrequency ?? this.alcoholFrequency,
      imagePaths: imagePaths ?? this.imagePaths,
      riskScore: riskScore ?? this.riskScore,
      riskLevel: riskLevel ?? this.riskLevel,
      ageAtFirstPeriod: ageAtFirstPeriod ?? this.ageAtFirstPeriod,
      irregularPeriods: irregularPeriods ?? this.irregularPeriods,
      ageAtFirstChildbirth: ageAtFirstChildbirth ?? this.ageAtFirstChildbirth,
      breastfeedingHistory: breastfeedingHistory ?? this.breastfeedingHistory,
      familyHistory: familyHistory ?? this.familyHistory,
      ethnicity: ethnicity ?? this.ethnicity,
      phq9Answers: phq9Answers ?? this.phq9Answers,
      phq9TotalScore: phq9TotalScore ?? this.phq9TotalScore,
      phq9Severity: phq9Severity ?? this.phq9Severity,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
    );
  }

  @override
  List<Object?> get props => [
        id,
        formType,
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
        ageAtFirstPeriod,
        irregularPeriods,
        ageAtFirstChildbirth,
        breastfeedingHistory,
        familyHistory,
        ethnicity,
        phq9Answers,
        phq9TotalScore,
        phq9Severity,
        createdAt,
        synced,
      ];

  FormEntryIsar toIsar() {
    final entity = FormEntryIsar()
      ..formType = formType
      ..name = name
      ..age = age
      ..gender = gender.name
      ..state = state
      ..district = district
      ..cigaretteBidi = cigaretteBidi.name
      ..smokelessTobacco = smokelessTobacco.name
      ..arecaNut = arecaNut.name
      ..alcohol = alcohol.name
      ..alcoholFrequency = alcoholFrequency
      ..imagePaths = imagePaths
      ..riskScore = riskScore
      ..riskLevel = riskLevel
      ..ageAtFirstPeriod = ageAtFirstPeriod
      ..irregularPeriods = irregularPeriods
      ..ageAtFirstChildbirth = ageAtFirstChildbirth
      ..breastfeedingHistory = breastfeedingHistory
      ..familyHistory = familyHistory
      ..ethnicity = ethnicity
      ..phq9Answers = phq9Answers
      ..phq9TotalScore = phq9TotalScore
      ..phq9Severity = phq9Severity
      ..createdAt = createdAt
      ..synced = synced;
    if (id != null) {
      entity.id = id!;
    }
    return entity;
  }

  static FormEntry fromIsar(FormEntryIsar value) {
    return FormEntry(
      id: value.id,
      formType: value.formType,
      name: value.name,
      age: value.age,
      gender: _genderFromString(value.gender),
      state: value.state,
      district: value.district,
      cigaretteBidi: _habitStatusFromString(value.cigaretteBidi),
      smokelessTobacco: _habitStatusFromString(value.smokelessTobacco),
      arecaNut: _habitStatusFromString(value.arecaNut),
      alcohol: _habitStatusFromString(value.alcohol),
      alcoholFrequency: value.alcoholFrequency,
      imagePaths: value.imagePaths,
      riskScore: value.riskScore,
      riskLevel: value.riskLevel,
      ageAtFirstPeriod: value.ageAtFirstPeriod,
      irregularPeriods: value.irregularPeriods,
      ageAtFirstChildbirth: value.ageAtFirstChildbirth,
      breastfeedingHistory: value.breastfeedingHistory,
      familyHistory: value.familyHistory,
      ethnicity: value.ethnicity,
      phq9Answers: value.phq9Answers,
      phq9TotalScore: value.phq9TotalScore,
      phq9Severity: value.phq9Severity,
      createdAt: value.createdAt,
      synced: value.synced,
    );
  }

  static Gender _genderFromString(String value) {
    return Gender.values.firstWhere(
      (item) => item.name == value,
      orElse: () => Gender.other,
    );
  }

  static HabitStatus _habitStatusFromString(String value) {
    return HabitStatus.values.firstWhere(
      (item) => item.name == value,
      orElse: () => HabitStatus.never,
    );
  }
}
