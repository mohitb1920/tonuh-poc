import 'package:tanuh_poc/src/data/local/local_data_sources.dart';
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';
import 'package:tanuh_poc/src/data/remote/form_remote_data_source.dart';

class SyncResult {
  const SyncResult({
    required this.attempted,
    required this.succeeded,
    required this.failed,
  });

  final int attempted;
  final int succeeded;
  final int failed;

  bool get allSucceeded => attempted > 0 && failed == 0;
}

/// Snapshot of all three form stores (separate entities per form).
class FormCatalog {
  const FormCatalog({
    required this.habitEntries,
    required this.reproductiveEntries,
    required this.phq9Entries,
  });

  final List<HabitScreeningEntry> habitEntries;
  final List<ReproductiveRiskEntry> reproductiveEntries;
  final List<Phq9Entry> phq9Entries;

  int get totalCount =>
      habitEntries.length + reproductiveEntries.length + phq9Entries.length;
}

class FormRepository {
  FormRepository({
    required IsarLocalDataSource isarLocalDataSource,
    required SqliteLocalDataSource sqliteLocalDataSource,
    required FormRemoteDataSource remoteDataSource,
  })  : _isarLocalDataSource = isarLocalDataSource,
        _sqliteLocalDataSource = sqliteLocalDataSource,
        _remoteDataSource = remoteDataSource;

  final IsarLocalDataSource _isarLocalDataSource;
  final SqliteLocalDataSource _sqliteLocalDataSource;
  final FormRemoteDataSource _remoteDataSource;

  /// After SQLite migration (v6), Isar may be empty until we mirror once.
  Future<void> _bootstrapIsarFromSqliteIfNeeded() async {
    final shH = await _sqliteLocalDataSource.readAllHabits();
    final isH = await _isarLocalDataSource.readAllHabits();
    if (isH.isEmpty && shH.isNotEmpty) {
      for (final e in shH) {
        await _isarLocalDataSource.saveHabit(e);
      }
    }
    final shR = await _sqliteLocalDataSource.readAllReproductive();
    final isR = await _isarLocalDataSource.readAllReproductive();
    if (isR.isEmpty && shR.isNotEmpty) {
      for (final e in shR) {
        await _isarLocalDataSource.saveReproductive(e);
      }
    }
    final shP = await _sqliteLocalDataSource.readAllPhq9();
    final isP = await _isarLocalDataSource.readAllPhq9();
    if (isP.isEmpty && shP.isNotEmpty) {
      for (final e in shP) {
        await _isarLocalDataSource.savePhq9(e);
      }
    }
  }

  Future<HabitScreeningEntry> saveHabit(HabitScreeningEntry entry) async {
    final local = entry.copyWith(synced: false, resetRemoteId: true);
    final saved = await _isarLocalDataSource.saveHabit(local);
    await _sqliteLocalDataSource.saveHabit(saved);
    return saved;
  }

  Future<ReproductiveRiskEntry> saveReproductive(ReproductiveRiskEntry entry) async {
    final local = entry.copyWith(synced: false, resetRemoteId: true);
    final saved = await _isarLocalDataSource.saveReproductive(local);
    await _sqliteLocalDataSource.saveReproductive(saved);
    return saved;
  }

  Future<Phq9Entry> savePhq9(Phq9Entry entry) async {
    final local = entry.copyWith(synced: false, resetRemoteId: true);
    final saved = await _isarLocalDataSource.savePhq9(local);
    await _sqliteLocalDataSource.savePhq9(saved);
    return saved;
  }

  Future<FormCatalog> fetchAllEntries() async {
    await _bootstrapIsarFromSqliteIfNeeded();
    return FormCatalog(
      habitEntries: await _isarLocalDataSource.readAllHabits(),
      reproductiveEntries: await _isarLocalDataSource.readAllReproductive(),
      phq9Entries: await _isarLocalDataSource.readAllPhq9(),
    );
  }

  Future<SyncResult> syncPendingEntries() async {
    await _bootstrapIsarFromSqliteIfNeeded();
    var attempted = 0;
    var succeeded = 0;
    var failed = 0;

    final habits = await _isarLocalDataSource.readAllHabits();
    for (final entry in habits.where((e) => !e.synced)) {
      attempted++;
      try {
        final updated = await _remoteDataSource.createHabitEntry(entry);
        if (updated.synced &&
            updated.remoteId != null &&
            updated.remoteId!.isNotEmpty &&
            updated.id != null) {
          await _isarLocalDataSource.saveHabit(updated);
          await _sqliteLocalDataSource.saveHabit(updated);
          succeeded++;
        } else {
          failed++;
        }
      } catch (_) {
        failed++;
      }
    }

    final reproductive = await _isarLocalDataSource.readAllReproductive();
    for (final entry in reproductive.where((e) => !e.synced)) {
      attempted++;
      try {
        final updated = await _remoteDataSource.createReproductiveEntry(entry);
        if (updated.synced &&
            updated.remoteId != null &&
            updated.remoteId!.isNotEmpty &&
            updated.id != null) {
          await _isarLocalDataSource.saveReproductive(updated);
          await _sqliteLocalDataSource.saveReproductive(updated);
          succeeded++;
        } else {
          failed++;
        }
      } catch (_) {
        failed++;
      }
    }

    final phq9 = await _isarLocalDataSource.readAllPhq9();
    for (final entry in phq9.where((e) => !e.synced)) {
      attempted++;
      try {
        final updated = await _remoteDataSource.createPhq9Entry(entry);
        if (updated.synced &&
            updated.remoteId != null &&
            updated.remoteId!.isNotEmpty &&
            updated.id != null) {
          await _isarLocalDataSource.savePhq9(updated);
          await _sqliteLocalDataSource.savePhq9(updated);
          succeeded++;
        } else {
          failed++;
        }
      } catch (_) {
        failed++;
      }
    }

    return SyncResult(
      attempted: attempted,
      succeeded: succeeded,
      failed: failed,
    );
  }
}
