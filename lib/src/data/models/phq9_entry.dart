import 'package:equatable/equatable.dart';
import 'package:isar/isar.dart';

part 'phq9_entry.g.dart';

@collection
class Phq9EntryIsar {
  Id id = Isar.autoIncrement;
  List<int> scores = [];
  late int totalScore;
  late String severity;
  late DateTime createdAt;
  bool synced = false;
  String? remoteId;
}

/// Local + API entity for Health Form-3 (PHQ-9) only.
class Phq9Entry extends Equatable {
  const Phq9Entry({
    this.id,
    required this.scores,
    required this.totalScore,
    required this.severity,
    required this.createdAt,
    this.synced = false,
    this.remoteId,
  });

  final int? id;
  final List<int> scores;
  final int totalScore;
  final String severity;
  final DateTime createdAt;
  final bool synced;
  final String? remoteId;

  Phq9Entry copyWith({
    int? id,
    List<int>? scores,
    int? totalScore,
    String? severity,
    DateTime? createdAt,
    bool? synced,
    String? remoteId,
    bool resetRemoteId = false,
  }) {
    return Phq9Entry(
      id: id ?? this.id,
      scores: scores ?? this.scores,
      totalScore: totalScore ?? this.totalScore,
      severity: severity ?? this.severity,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
      remoteId: resetRemoteId ? null : (remoteId ?? this.remoteId),
    );
  }

  @override
  List<Object?> get props =>
      [id, scores, totalScore, severity, createdAt, synced, remoteId];

  Phq9EntryIsar toIsar() {
    final e = Phq9EntryIsar()
      ..scores = scores
      ..totalScore = totalScore
      ..severity = severity
      ..createdAt = createdAt
      ..synced = synced
      ..remoteId = remoteId;
    if (id != null) {
      e.id = id!;
    }
    return e;
  }

  static Phq9Entry fromIsar(Phq9EntryIsar v) {
    return Phq9Entry(
      id: v.id,
      scores: v.scores,
      totalScore: v.totalScore,
      severity: v.severity,
      createdAt: v.createdAt,
      synced: v.synced,
      remoteId: v.remoteId,
    );
  }
}
