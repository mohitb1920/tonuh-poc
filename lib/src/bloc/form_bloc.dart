import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/bloc/form_state.dart';
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';
import 'package:tanuh_poc/src/data/repository/form_repository.dart';

class FormBloc extends Bloc<FormEvent, FormState> {
  FormBloc(this._repository) : super(const FormState()) {
    on<LoadEntriesRequested>(_onLoadEntries);
    on<AddFormEntryRequested>(_onAddFormEntry);
    on<AddFormTwoEntryRequested>(_onAddFormTwoEntry);
    on<AddFormThreeEntryRequested>(_onAddFormThreeEntry);
    on<SyncEntriesRequested>(_onSyncEntries);
  }

  final FormRepository _repository;

  Future<void> _onLoadEntries(
    LoadEntriesRequested event,
    Emitter<FormState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, message: null));
    final catalog = await _repository.fetchAllEntries();
    emit(
      state.copyWith(
        habitEntries: catalog.habitEntries,
        reproductiveEntries: catalog.reproductiveEntries,
        phq9Entries: catalog.phq9Entries,
        isLoading: false,
        message: null,
      ),
    );
  }

  Future<void> _onAddFormEntry(
    AddFormEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = HabitScreeningEntry(
      name: event.name,
      age: event.age,
      gender: event.gender,
      state: event.state,
      district: event.district,
      cigaretteBidi: event.cigaretteBidi,
      smokelessTobacco: event.smokelessTobacco,
      arecaNut: event.arecaNut,
      alcohol: event.alcohol,
      alcoholFrequency: event.alcoholFrequency,
      imagePaths: event.imagePaths,
      riskScore: event.riskScore,
      riskLevel: event.riskLevel,
      createdAt: DateTime.now(),
      synced: false,
    );
    await _repository.saveHabit(entry);
    final catalog = await _repository.fetchAllEntries();
    emit(
      state.copyWith(
        habitEntries: catalog.habitEntries,
        reproductiveEntries: catalog.reproductiveEntries,
        phq9Entries: catalog.phq9Entries,
        message: 'Form saved locally.',
      ),
    );
  }

  Future<void> _onAddFormTwoEntry(
    AddFormTwoEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = ReproductiveRiskEntry(
      age: event.age,
      ageAtFirstPeriod: event.ageAtFirstPeriod,
      irregularPeriods: event.irregularPeriods,
      ageAtFirstChildbirth: event.ageAtFirstChildbirth,
      breastfeedingHistory: event.breastfeedingHistory,
      familyHistory: event.familyHistory,
      ethnicity: event.ethnicity,
      riskScore: event.riskScore,
      riskLevel: event.riskLevel,
      createdAt: DateTime.now(),
      synced: false,
    );
    await _repository.saveReproductive(entry);
    final catalog = await _repository.fetchAllEntries();
    emit(
      state.copyWith(
        habitEntries: catalog.habitEntries,
        reproductiveEntries: catalog.reproductiveEntries,
        phq9Entries: catalog.phq9Entries,
        message: 'Form-2 saved locally.',
      ),
    );
  }

  Future<void> _onSyncEntries(
    SyncEntriesRequested event,
    Emitter<FormState> emit,
  ) async {
    emit(state.copyWith(isSyncing: true, message: null));
    final result = await _repository.syncPendingEntries();
    final catalog = await _repository.fetchAllEntries();
    final String syncMessage;
    if (result.attempted == 0) {
      syncMessage = 'No pending records to sync.';
    } else if (result.allSucceeded) {
      syncMessage = 'All records synced successfully.';
    } else if (result.succeeded == 0) {
      syncMessage =
          'Sync failed. Could not upload ${result.failed} record(s).';
    } else {
      syncMessage =
          'Synced ${result.succeeded} of ${result.attempted} record(s). ${result.failed} failed.';
    }
    emit(
      state.copyWith(
        habitEntries: catalog.habitEntries,
        reproductiveEntries: catalog.reproductiveEntries,
        phq9Entries: catalog.phq9Entries,
        isSyncing: false,
        message: syncMessage,
      ),
    );
  }

  Future<void> _onAddFormThreeEntry(
    AddFormThreeEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = Phq9Entry(
      scores: event.answers,
      totalScore: event.totalScore,
      severity: event.severity,
      createdAt: DateTime.now(),
      synced: false,
    );
    await _repository.savePhq9(entry);
    final catalog = await _repository.fetchAllEntries();
    emit(
      state.copyWith(
        habitEntries: catalog.habitEntries,
        reproductiveEntries: catalog.reproductiveEntries,
        phq9Entries: catalog.phq9Entries,
        message: 'Form-3 saved locally.',
      ),
    );
  }
}
