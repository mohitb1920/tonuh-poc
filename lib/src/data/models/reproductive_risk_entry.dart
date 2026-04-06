import 'package:equatable/equatable.dart';
import 'package:isar/isar.dart';

part 'reproductive_risk_entry.g.dart';

@collection
class ReproductiveRiskEntryIsar {
  Id id = Isar.autoIncrement;
  late int age;
  late int ageAtFirstPeriod;
  bool irregularPeriods = false;
  int? ageAtFirstChildbirth;
  late String breastfeedingHistory;
  bool familyHistory = false;
  late String ethnicity;
  late int riskScore;
  late String riskLevel;
  late DateTime createdAt;
  bool synced = false;
  String? remoteId;
}

/// Local + API entity for Health Form-2 (reproductive risk) only.
class ReproductiveRiskEntry extends Equatable {
  const ReproductiveRiskEntry({
    this.id,
    required this.age,
    required this.ageAtFirstPeriod,
    required this.irregularPeriods,
    this.ageAtFirstChildbirth,
    required this.breastfeedingHistory,
    required this.familyHistory,
    required this.ethnicity,
    required this.riskScore,
    required this.riskLevel,
    required this.createdAt,
    this.synced = false,
    this.remoteId,
  });

  final int? id;
  final int age;
  final int ageAtFirstPeriod;
  final bool irregularPeriods;
  final int? ageAtFirstChildbirth;
  final String breastfeedingHistory;
  final bool familyHistory;
  final String ethnicity;
  final int riskScore;
  final String riskLevel;
  final DateTime createdAt;
  final bool synced;
  final String? remoteId;

  ReproductiveRiskEntry copyWith({
    int? id,
    int? age,
    int? ageAtFirstPeriod,
    bool? irregularPeriods,
    int? ageAtFirstChildbirth,
    String? breastfeedingHistory,
    bool? familyHistory,
    String? ethnicity,
    int? riskScore,
    String? riskLevel,
    DateTime? createdAt,
    bool? synced,
    String? remoteId,
    bool resetRemoteId = false,
  }) {
    return ReproductiveRiskEntry(
      id: id ?? this.id,
      age: age ?? this.age,
      ageAtFirstPeriod: ageAtFirstPeriod ?? this.ageAtFirstPeriod,
      irregularPeriods: irregularPeriods ?? this.irregularPeriods,
      ageAtFirstChildbirth: ageAtFirstChildbirth ?? this.ageAtFirstChildbirth,
      breastfeedingHistory: breastfeedingHistory ?? this.breastfeedingHistory,
      familyHistory: familyHistory ?? this.familyHistory,
      ethnicity: ethnicity ?? this.ethnicity,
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
        age,
        ageAtFirstPeriod,
        irregularPeriods,
        ageAtFirstChildbirth,
        breastfeedingHistory,
        familyHistory,
        ethnicity,
        riskScore,
        riskLevel,
        createdAt,
        synced,
        remoteId,
      ];

  ReproductiveRiskEntryIsar toIsar() {
    final e = ReproductiveRiskEntryIsar()
      ..age = age
      ..ageAtFirstPeriod = ageAtFirstPeriod
      ..irregularPeriods = irregularPeriods
      ..ageAtFirstChildbirth = ageAtFirstChildbirth
      ..breastfeedingHistory = breastfeedingHistory
      ..familyHistory = familyHistory
      ..ethnicity = ethnicity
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

  static ReproductiveRiskEntry fromIsar(ReproductiveRiskEntryIsar v) {
    return ReproductiveRiskEntry(
      id: v.id,
      age: v.age,
      ageAtFirstPeriod: v.ageAtFirstPeriod,
      irregularPeriods: v.irregularPeriods,
      ageAtFirstChildbirth: v.ageAtFirstChildbirth,
      breastfeedingHistory: v.breastfeedingHistory,
      familyHistory: v.familyHistory,
      ethnicity: v.ethnicity,
      riskScore: v.riskScore,
      riskLevel: v.riskLevel,
      createdAt: v.createdAt,
      synced: v.synced,
      remoteId: v.remoteId,
    );
  }
}
