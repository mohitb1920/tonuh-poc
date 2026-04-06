import 'package:equatable/equatable.dart';
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';

class FormState extends Equatable {
  const FormState({
    this.habitEntries = const [],
    this.reproductiveEntries = const [],
    this.phq9Entries = const [],
    this.isLoading = false,
    this.isSyncing = false,
    this.message,
  });

  final List<HabitScreeningEntry> habitEntries;
  final List<ReproductiveRiskEntry> reproductiveEntries;
  final List<Phq9Entry> phq9Entries;

  int get totalRecordCount =>
      habitEntries.length + reproductiveEntries.length + phq9Entries.length;

  final bool isLoading;
  final bool isSyncing;
  final String? message;

  FormState copyWith({
    List<HabitScreeningEntry>? habitEntries,
    List<ReproductiveRiskEntry>? reproductiveEntries,
    List<Phq9Entry>? phq9Entries,
    bool? isLoading,
    bool? isSyncing,
    String? message,
  }) {
    return FormState(
      habitEntries: habitEntries ?? this.habitEntries,
      reproductiveEntries: reproductiveEntries ?? this.reproductiveEntries,
      phq9Entries: phq9Entries ?? this.phq9Entries,
      isLoading: isLoading ?? this.isLoading,
      isSyncing: isSyncing ?? this.isSyncing,
      message: message,
    );
  }

  @override
  List<Object?> get props => [
        habitEntries,
        reproductiveEntries,
        phq9Entries,
        isLoading,
        isSyncing,
        message,
      ];
}
