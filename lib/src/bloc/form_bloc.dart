import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/bloc/form_state.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';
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
    final entries = await _repository.fetchEntries();
    emit(state.copyWith(entries: entries, isLoading: false, message: null));
  }

  Future<void> _onAddFormEntry(
    AddFormEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = FormEntry(
      formType: 'form1',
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
    final savedEntry = await _repository.saveFormEntry(entry);
    final entries = await _repository.fetchEntries();
    emit(
      state.copyWith(
        entries: entries,
        message: savedEntry.synced
            ? 'Form saved to backend.'
            : 'Form saved locally.',
      ),
    );
  }

  Future<void> _onAddFormTwoEntry(
    AddFormTwoEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = FormEntry(
      formType: 'form2',
      name: 'Form-2 Record',
      age: event.age,
      gender: Gender.other,
      state: 'Karnataka',
      district: 'Bengaluru Urban',
      cigaretteBidi: HabitStatus.never,
      smokelessTobacco: HabitStatus.never,
      arecaNut: HabitStatus.never,
      alcohol: HabitStatus.never,
      imagePaths: const [],
      riskScore: event.riskScore,
      riskLevel: event.riskLevel,
      ageAtFirstPeriod: event.ageAtFirstPeriod,
      irregularPeriods: event.irregularPeriods,
      ageAtFirstChildbirth: event.ageAtFirstChildbirth,
      breastfeedingHistory: event.breastfeedingHistory,
      familyHistory: event.familyHistory,
      ethnicity: event.ethnicity,
      createdAt: DateTime.now(),
      synced: false,
    );
    final savedEntry = await _repository.saveFormEntry(entry);
    final entries = await _repository.fetchEntries();
    emit(
      state.copyWith(
        entries: entries,
        message: savedEntry.synced
            ? 'Form-2 saved to backend.'
            : 'Form-2 saved locally.',
      ),
    );
  }

  Future<void> _onSyncEntries(
    SyncEntriesRequested event,
    Emitter<FormState> emit,
  ) async {
    emit(state.copyWith(isSyncing: true, message: null));
    final syncedCount = await _repository.syncPendingEntries();
    final entries = await _repository.fetchEntries();
    emit(
      state.copyWith(
        entries: entries,
        isSyncing: false,
        message: syncedCount == 0
            ? 'No pending records to sync.'
            : 'Synced $syncedCount record(s).',
      ),
    );
  }

  Future<void> _onAddFormThreeEntry(
    AddFormThreeEntryRequested event,
    Emitter<FormState> emit,
  ) async {
    final entry = FormEntry(
      formType: 'form3',
      name: 'Form-3 PHQ-9',
      age: 0,
      gender: Gender.other,
      state: 'Karnataka',
      district: 'Bengaluru Urban',
      cigaretteBidi: HabitStatus.never,
      smokelessTobacco: HabitStatus.never,
      arecaNut: HabitStatus.never,
      alcohol: HabitStatus.never,
      imagePaths: const [],
      phq9Answers: event.answers,
      phq9TotalScore: event.totalScore,
      phq9Severity: event.severity,
      riskScore: event.totalScore,
      riskLevel: event.severity,
      createdAt: DateTime.now(),
      synced: false,
    );
    final savedEntry = await _repository.saveFormEntry(entry);
    final entries = await _repository.fetchEntries();
    emit(
      state.copyWith(
        entries: entries,
        message: savedEntry.synced
            ? 'Form-3 saved to backend.'
            : 'Form-3 saved locally.',
      ),
    );
  }
}
