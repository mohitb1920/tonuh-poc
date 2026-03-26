import 'package:tanuh_poc/src/data/local/local_data_sources.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';

class FormRepository {
  FormRepository({
    required IsarLocalDataSource isarLocalDataSource,
    required SqliteLocalDataSource sqliteLocalDataSource,
  })  : _isarLocalDataSource = isarLocalDataSource,
        _sqliteLocalDataSource = sqliteLocalDataSource;

  final IsarLocalDataSource _isarLocalDataSource;
  final SqliteLocalDataSource _sqliteLocalDataSource;

  Future<void> saveFormEntry(FormEntry entry) async {
    await _isarLocalDataSource.saveEntry(entry);
    await _sqliteLocalDataSource.saveEntry(entry);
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

    await _isarLocalDataSource.markSynced(
      pending.where((entry) => entry.id != null).map((entry) => entry.id!),
    );
    await _sqliteLocalDataSource.markAllSynced();
    return pending.length;
  }
}
