import 'package:equatable/equatable.dart';
import 'package:isar/isar.dart';
import 'package:tanuh_poc/src/data/models/form_enums.dart';

part 'habit_screening_entry.g.dart';

@collection
class HabitScreeningEntryIsar {
  Id id = Isar.autoIncrement;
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
  late DateTime createdAt;
  bool synced = false;
  String? remoteId;
}

/// Local + API entity for Health Form-1 (habit screening) only.
class HabitScreeningEntry extends Equatable {
  const HabitScreeningEntry({
    this.id,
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
    required this.createdAt,
    this.synced = false,
    this.remoteId,
  });

  final int? id;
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
  final DateTime createdAt;
  final bool synced;
  final String? remoteId;

  HabitScreeningEntry copyWith({
    int? id,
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
    DateTime? createdAt,
    bool? synced,
    String? remoteId,
    bool resetRemoteId = false,
  }) {
    return HabitScreeningEntry(
      id: id ?? this.id,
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
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
      remoteId: resetRemoteId ? null : (remoteId ?? this.remoteId),
    );
  }

  @override
  List<Object?> get props => [
        id,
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
        createdAt,
        synced,
        remoteId,
      ];

  HabitScreeningEntryIsar toIsar() {
    final e = HabitScreeningEntryIsar()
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
      ..createdAt = createdAt
      ..synced = synced
      ..remoteId = remoteId;
    if (id != null) {
      e.id = id!;
    }
    return e;
  }

  static HabitScreeningEntry fromIsar(HabitScreeningEntryIsar v) {
    return HabitScreeningEntry(
      id: v.id,
      name: v.name,
      age: v.age,
      gender: _genderFromString(v.gender),
      state: v.state,
      district: v.district,
      cigaretteBidi: _habitFromString(v.cigaretteBidi),
      smokelessTobacco: _habitFromString(v.smokelessTobacco),
      arecaNut: _habitFromString(v.arecaNut),
      alcohol: _habitFromString(v.alcohol),
      alcoholFrequency: v.alcoholFrequency,
      imagePaths: v.imagePaths,
      riskScore: v.riskScore,
      riskLevel: v.riskLevel,
      createdAt: v.createdAt,
      synced: v.synced,
      remoteId: v.remoteId,
    );
  }

  static Gender _genderFromString(String s) => Gender.values.firstWhere(
        (e) => e.name == s,
        orElse: () => Gender.other,
      );

  static HabitStatus _habitFromString(String s) => HabitStatus.values.firstWhere(
        (e) => e.name == s,
        orElse: () => HabitStatus.never,
      );
}
