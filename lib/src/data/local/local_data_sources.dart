import 'package:isar/isar.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';

class IsarLocalDataSource {
  IsarLocalDataSource(this._isar);

  final Isar _isar;

  static Future<IsarLocalDataSource> create() async {
    final directory = await getApplicationDocumentsDirectory();
    final isar = await Isar.open(
      [FormEntryIsarSchema],
      directory: directory.path,
      name: 'form_entries',
    );
    return IsarLocalDataSource(isar);
  }

  Future<void> saveEntry(FormEntry entry) async {
    final entity = entry.toIsar();
    await _isar.writeTxn(() async {
      await _isar.formEntryIsars.put(entity);
    });
  }

  Future<List<FormEntry>> readAllEntries() async {
    final list =
        await _isar.formEntryIsars.where().sortByCreatedAtDesc().findAll();
    return list.map(FormEntry.fromIsar).toList();
  }

  Future<void> markSynced(Iterable<int> ids) async {
    await _isar.writeTxn(() async {
      for (final id in ids) {
        final entity = await _isar.formEntryIsars.get(id);
        if (entity != null) {
          entity.synced = true;
          await _isar.formEntryIsars.put(entity);
        }
      }
    });
  }
}

class SqliteLocalDataSource {
  SqliteLocalDataSource(this._database);

  final Database _database;

  static Future<SqliteLocalDataSource> create() async {
    final dbPath = await getDatabasesPath();
    final database = await openDatabase(
      p.join(dbPath, 'form_entries.db'),
      version: 4,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE form_entries(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            form_type TEXT NOT NULL,
            name TEXT NOT NULL,
            age INTEGER NOT NULL,
            gender TEXT NOT NULL,
            state TEXT NOT NULL,
            district TEXT NOT NULL,
            cigarette_bidi TEXT NOT NULL,
            smokeless_tobacco TEXT NOT NULL,
            areca_nut TEXT NOT NULL,
            alcohol TEXT NOT NULL,
            alcohol_frequency INTEGER,
            image_paths TEXT NOT NULL,
            risk_score INTEGER,
            risk_level TEXT,
            age_at_first_period INTEGER,
            irregular_periods INTEGER,
            age_at_first_childbirth INTEGER,
            breastfeeding_history TEXT,
            family_history INTEGER,
            ethnicity TEXT,
            phq9_answers TEXT,
            phq9_total_score INTEGER,
            phq9_severity TEXT,
            created_at TEXT NOT NULL,
            synced INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN state TEXT DEFAULT "Karnataka"');
          await db.execute(
            'ALTER TABLE form_entries ADD COLUMN district TEXT DEFAULT "Bengaluru Urban"',
          );
          await db.execute(
            'ALTER TABLE form_entries ADD COLUMN cigarette_bidi TEXT DEFAULT "never"',
          );
          await db.execute(
            'ALTER TABLE form_entries ADD COLUMN smokeless_tobacco TEXT DEFAULT "never"',
          );
          await db.execute(
            'ALTER TABLE form_entries ADD COLUMN areca_nut TEXT DEFAULT "never"',
          );
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN alcohol TEXT DEFAULT "never"');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN alcohol_frequency INTEGER');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN image_paths TEXT DEFAULT ""');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN risk_score INTEGER');
          await db
              .execute('ALTER TABLE form_entries ADD COLUMN risk_level TEXT');
        }
        if (oldVersion < 3) {
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN form_type TEXT DEFAULT "form1"');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN age_at_first_period INTEGER');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN irregular_periods INTEGER');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN age_at_first_childbirth INTEGER');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN breastfeeding_history TEXT');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN family_history INTEGER');
          await db
              .execute('ALTER TABLE form_entries ADD COLUMN ethnicity TEXT');
        }
        if (oldVersion < 4) {
          await db
              .execute('ALTER TABLE form_entries ADD COLUMN phq9_answers TEXT');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN phq9_total_score INTEGER');
          await db.execute(
              'ALTER TABLE form_entries ADD COLUMN phq9_severity TEXT');
        }
      },
    );
    return SqliteLocalDataSource(database);
  }

  Future<void> saveEntry(FormEntry entry) async {
    await _database.insert('form_entries', {
      'form_type': entry.formType,
      'name': entry.name,
      'age': entry.age,
      'gender': entry.gender.name,
      'state': entry.state,
      'district': entry.district,
      'cigarette_bidi': entry.cigaretteBidi.name,
      'smokeless_tobacco': entry.smokelessTobacco.name,
      'areca_nut': entry.arecaNut.name,
      'alcohol': entry.alcohol.name,
      'alcohol_frequency': entry.alcoholFrequency,
      'image_paths': entry.imagePaths.join('||'),
      'risk_score': entry.riskScore,
      'risk_level': entry.riskLevel,
      'age_at_first_period': entry.ageAtFirstPeriod,
      'irregular_periods': entry.irregularPeriods == null
          ? null
          : (entry.irregularPeriods! ? 1 : 0),
      'age_at_first_childbirth': entry.ageAtFirstChildbirth,
      'breastfeeding_history': entry.breastfeedingHistory,
      'family_history':
          entry.familyHistory == null ? null : (entry.familyHistory! ? 1 : 0),
      'ethnicity': entry.ethnicity,
      'phq9_answers': entry.phq9Answers.join(','),
      'phq9_total_score': entry.phq9TotalScore,
      'phq9_severity': entry.phq9Severity,
      'created_at': entry.createdAt.toIso8601String(),
      'synced': entry.synced ? 1 : 0,
    });
  }

  Future<List<FormEntry>> readAllEntries() async {
    final rows = await _database.query(
      'form_entries',
      orderBy: 'created_at DESC',
    );
    return rows
        .map(
          (row) => FormEntry(
            id: row['id'] as int?,
            formType: row['form_type'] as String? ?? 'form1',
            name: row['name'] as String,
            age: row['age'] as int,
            gender: Gender.values.firstWhere(
              (g) => g.name == (row['gender'] as String),
              orElse: () => Gender.other,
            ),
            state: row['state'] as String? ?? 'Karnataka',
            district: row['district'] as String? ?? 'Bengaluru Urban',
            cigaretteBidi: HabitStatus.values.firstWhere(
              (h) => h.name == (row['cigarette_bidi'] as String? ?? 'never'),
              orElse: () => HabitStatus.never,
            ),
            smokelessTobacco: HabitStatus.values.firstWhere(
              (h) => h.name == (row['smokeless_tobacco'] as String? ?? 'never'),
              orElse: () => HabitStatus.never,
            ),
            arecaNut: HabitStatus.values.firstWhere(
              (h) => h.name == (row['areca_nut'] as String? ?? 'never'),
              orElse: () => HabitStatus.never,
            ),
            alcohol: HabitStatus.values.firstWhere(
              (h) => h.name == (row['alcohol'] as String? ?? 'never'),
              orElse: () => HabitStatus.never,
            ),
            alcoholFrequency: row['alcohol_frequency'] as int?,
            imagePaths: ((row['image_paths'] as String?) ?? '')
                .split('||')
                .where((e) => e.isNotEmpty)
                .toList(),
            riskScore: row['risk_score'] as int?,
            riskLevel: row['risk_level'] as String?,
            ageAtFirstPeriod: row['age_at_first_period'] as int?,
            irregularPeriods: (row['irregular_periods'] as int?) == null
                ? null
                : (row['irregular_periods'] as int) == 1,
            ageAtFirstChildbirth: row['age_at_first_childbirth'] as int?,
            breastfeedingHistory: row['breastfeeding_history'] as String?,
            familyHistory: (row['family_history'] as int?) == null
                ? null
                : (row['family_history'] as int) == 1,
            ethnicity: row['ethnicity'] as String?,
            phq9Answers: ((row['phq9_answers'] as String?) ?? '')
                .split(',')
                .where((value) => value.isNotEmpty)
                .map(int.parse)
                .toList(),
            phq9TotalScore: row['phq9_total_score'] as int?,
            phq9Severity: row['phq9_severity'] as String?,
            createdAt: DateTime.parse(row['created_at'] as String),
            synced: (row['synced'] as int) == 1,
          ),
        )
        .toList();
  }

  Future<void> markAllSynced() async {
    await _database.update('form_entries', {'synced': 1});
  }

  Future<void> markSyncedByIds(Iterable<int> ids) async {
    if (ids.isEmpty) {
      return;
    }
    final whereClause = ids.map((_) => '?').join(',');
    await _database.update(
      'form_entries',
      {'synced': 1},
      where: 'id IN ($whereClause)',
      whereArgs: ids.toList(),
    );
  }
}
