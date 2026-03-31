import 'package:tanuh_poc/src/data/local/local_data_sources.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';
import 'package:tanuh_poc/src/data/remote/form_remote_data_source.dart';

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

  Future<FormEntry> saveFormEntry(FormEntry entry) async {
    try {
      final syncedEntry = await _remoteDataSource.createFormEntry(entry);
      await _isarLocalDataSource.saveEntry(syncedEntry);
      await _sqliteLocalDataSource.saveEntry(syncedEntry);
      return syncedEntry;
    } catch (_) {
      await _isarLocalDataSource.saveEntry(entry);
      await _sqliteLocalDataSource.saveEntry(entry);
      return entry;
    }
  }

  Future<List<FormEntry>> fetchEntries() async {
    return _isarLocalDataSource.readAllEntries();
  }

  Future<int> syncPendingEntries() async {
    final entries = await _isarLocalDataSource.readAllEntries();
    final pending = entries.where((entry) => !entry.synced).toList();
    if (pending.isEmpty) {
      return 0;
    }
    final syncedIds = <int>[];
    for (final entry in pending) {
      try {
        await _remoteDataSource.createFormEntry(entry);
        if (entry.id != null) {
          syncedIds.add(entry.id!);
        }
      } catch (_) {
        // Keep this record pending and continue with the rest.
      }
    }
    if (syncedIds.isEmpty) {
      return 0;
    }
    await _isarLocalDataSource.markSynced(syncedIds);
    await _sqliteLocalDataSource.markSyncedByIds(syncedIds);
    return syncedIds.length;
  }
}
