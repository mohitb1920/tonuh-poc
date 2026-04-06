import 'package:isar/isar.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:tanuh_poc/src/data/models/form_enums.dart';
import 'package:tanuh_poc/src/data/models/habit_screening_entry.dart';
import 'package:tanuh_poc/src/data/models/phq9_entry.dart';
import 'package:tanuh_poc/src/data/models/reproductive_risk_entry.dart';

class IsarLocalDataSource {
  IsarLocalDataSource(this._isar);

  final Isar _isar;

  static Future<IsarLocalDataSource> create() async {
    final directory = await getApplicationDocumentsDirectory();
    final isar = await Isar.open(
      [
        HabitScreeningEntryIsarSchema,
        ReproductiveRiskEntryIsarSchema,
        Phq9EntryIsarSchema,
      ],
      directory: directory.path,
      name: 'health_capture',
    );
    return IsarLocalDataSource(isar);
  }

  Future<HabitScreeningEntry> saveHabit(HabitScreeningEntry entry) async {
    final entity = entry.toIsar();
    await _isar.writeTxn(() async {
      await _isar.habitScreeningEntryIsars.put(entity);
    });
    return HabitScreeningEntry.fromIsar(entity);
  }

  Future<ReproductiveRiskEntry> saveReproductive(
    ReproductiveRiskEntry entry,
  ) async {
    final entity = entry.toIsar();
    await _isar.writeTxn(() async {
      await _isar.reproductiveRiskEntryIsars.put(entity);
    });
    return ReproductiveRiskEntry.fromIsar(entity);
  }

  Future<Phq9Entry> savePhq9(Phq9Entry entry) async {
    final entity = entry.toIsar();
    await _isar.writeTxn(() async {
      await _isar.phq9EntryIsars.put(entity);
    });
    return Phq9Entry.fromIsar(entity);
  }

  Future<List<HabitScreeningEntry>> readAllHabits() async {
    final list =
        await _isar.habitScreeningEntryIsars.where().sortByCreatedAtDesc().findAll();
    return list.map(HabitScreeningEntry.fromIsar).toList();
  }

  Future<List<ReproductiveRiskEntry>> readAllReproductive() async {
    final list = await _isar.reproductiveRiskEntryIsars
        .where()
        .sortByCreatedAtDesc()
        .findAll();
    return list.map(ReproductiveRiskEntry.fromIsar).toList();
  }

  Future<List<Phq9Entry>> readAllPhq9() async {
    final list =
        await _isar.phq9EntryIsars.where().sortByCreatedAtDesc().findAll();
    return list.map(Phq9Entry.fromIsar).toList();
  }
}

class SqliteLocalDataSource {
  SqliteLocalDataSource(this._database);

  final Database _database;

  static Future<SqliteLocalDataSource> create() async {
    final dbPath = await getDatabasesPath();
    final database = await openDatabase(
      p.join(dbPath, 'form_entries.db'),
      version: 6,
      onCreate: (db, version) async {
        await _createTypedTables(db);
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
        if (oldVersion < 5) {
          await db
              .execute('ALTER TABLE form_entries ADD COLUMN remote_id TEXT');
        }
        if (oldVersion < 6) {
          await _createTypedTables(db);
          await _migrateLegacyFormEntriesToTypedTables(db);
        }
      },
    );
    return SqliteLocalDataSource(database);
  }

  static Future<void> _createTypedTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS habit_screening_entries(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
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
        created_at TEXT NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0,
        remote_id TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS reproductive_risk_entries(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        age INTEGER NOT NULL,
        age_at_first_period INTEGER NOT NULL,
        irregular_periods INTEGER NOT NULL,
        age_at_first_childbirth INTEGER,
        breastfeeding_history TEXT NOT NULL,
        family_history INTEGER NOT NULL,
        ethnicity TEXT NOT NULL,
        risk_score INTEGER NOT NULL,
        risk_level TEXT NOT NULL,
        created_at TEXT NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0,
        remote_id TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE IF NOT EXISTS phq9_entries(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        scores TEXT NOT NULL,
        total_score INTEGER NOT NULL,
        severity TEXT NOT NULL,
        created_at TEXT NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0,
        remote_id TEXT
      )
    ''');
  }

  static Future<void> _migrateLegacyFormEntriesToTypedTables(Database db) async {
    try {
      final count = Sqflite.firstIntValue(
        await db.rawQuery(
          "SELECT COUNT(*) as c FROM sqlite_master WHERE type='table' AND name='form_entries'",
        ),
      );
      if (count != 1) return;

      final rows = await db.query('form_entries');
      for (final row in rows) {
        final formType = row['form_type'] as String? ?? 'form1';
        if (formType == 'form1') {
          await db.insert('habit_screening_entries', {
            'name': row['name'],
            'age': row['age'],
            'gender': row['gender'],
            'state': row['state'],
            'district': row['district'],
            'cigarette_bidi': row['cigarette_bidi'],
            'smokeless_tobacco': row['smokeless_tobacco'],
            'areca_nut': row['areca_nut'],
            'alcohol': row['alcohol'],
            'alcohol_frequency': row['alcohol_frequency'],
            'image_paths': row['image_paths'],
            'risk_score': row['risk_score'],
            'risk_level': row['risk_level'],
            'created_at': row['created_at'],
            'synced': row['synced'],
            'remote_id': row['remote_id'],
          });
        } else if (formType == 'form2') {
          await db.insert('reproductive_risk_entries', {
            'age': row['age'],
            'age_at_first_period': row['age_at_first_period'] ?? 0,
            'irregular_periods': (row['irregular_periods'] as int?) == 1 ? 1 : 0,
            'age_at_first_childbirth': row['age_at_first_childbirth'],
            'breastfeeding_history': row['breastfeeding_history'] ?? '',
            'family_history': (row['family_history'] as int?) == 1 ? 1 : 0,
            'ethnicity': row['ethnicity'] ?? '',
            'risk_score': row['risk_score'] ?? 0,
            'risk_level': row['risk_level'] ?? '',
            'created_at': row['created_at'],
            'synced': row['synced'],
            'remote_id': row['remote_id'],
          });
        } else if (formType == 'form3') {
          await db.insert('phq9_entries', {
            'scores': row['phq9_answers'] ?? '',
            'total_score': row['phq9_total_score'] ?? 0,
            'severity': row['phq9_severity'] ?? '',
            'created_at': row['created_at'],
            'synced': row['synced'],
            'remote_id': row['remote_id'],
          });
        }
      }
    } catch (_) {
      // Legacy table may be missing on fresh installs that jump to v6.
    }
  }

  Future<void> saveHabit(HabitScreeningEntry entry) async {
    final row = <String, Object?>{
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
      'created_at': entry.createdAt.toIso8601String(),
      'synced': entry.synced ? 1 : 0,
      'remote_id': entry.remoteId,
    };
    if (entry.id != null) {
      final updated = await _database.update(
        'habit_screening_entries',
        row,
        where: 'id = ?',
        whereArgs: [entry.id],
      );
      if (updated > 0) return;
    }
    await _database.insert(
      'habit_screening_entries',
      {...row, if (entry.id != null) 'id': entry.id},
    );
  }

  Future<void> saveReproductive(ReproductiveRiskEntry entry) async {
    final row = <String, Object?>{
      'age': entry.age,
      'age_at_first_period': entry.ageAtFirstPeriod,
      'irregular_periods': entry.irregularPeriods ? 1 : 0,
      'age_at_first_childbirth': entry.ageAtFirstChildbirth,
      'breastfeeding_history': entry.breastfeedingHistory,
      'family_history': entry.familyHistory ? 1 : 0,
      'ethnicity': entry.ethnicity,
      'risk_score': entry.riskScore,
      'risk_level': entry.riskLevel,
      'created_at': entry.createdAt.toIso8601String(),
      'synced': entry.synced ? 1 : 0,
      'remote_id': entry.remoteId,
    };
    if (entry.id != null) {
      final updated = await _database.update(
        'reproductive_risk_entries',
        row,
        where: 'id = ?',
        whereArgs: [entry.id],
      );
      if (updated > 0) return;
    }
    await _database.insert(
      'reproductive_risk_entries',
      {...row, if (entry.id != null) 'id': entry.id},
    );
  }

  Future<void> savePhq9(Phq9Entry entry) async {
    final row = <String, Object?>{
      'scores': entry.scores.join(','),
      'total_score': entry.totalScore,
      'severity': entry.severity,
      'created_at': entry.createdAt.toIso8601String(),
      'synced': entry.synced ? 1 : 0,
      'remote_id': entry.remoteId,
    };
    if (entry.id != null) {
      final updated = await _database.update(
        'phq9_entries',
        row,
        where: 'id = ?',
        whereArgs: [entry.id],
      );
      if (updated > 0) return;
    }
    await _database.insert(
      'phq9_entries',
      {...row, if (entry.id != null) 'id': entry.id},
    );
  }

  Future<List<HabitScreeningEntry>> readAllHabits() async {
    final rows = await _database.query(
      'habit_screening_entries',
      orderBy: 'created_at DESC',
    );
    return rows.map(_habitFromRow).toList();
  }

  Future<List<ReproductiveRiskEntry>> readAllReproductive() async {
    final rows = await _database.query(
      'reproductive_risk_entries',
      orderBy: 'created_at DESC',
    );
    return rows.map(_reproductiveFromRow).toList();
  }

  Future<List<Phq9Entry>> readAllPhq9() async {
    final rows = await _database.query(
      'phq9_entries',
      orderBy: 'created_at DESC',
    );
    return rows.map(_phq9FromRow).toList();
  }

  static HabitScreeningEntry _habitFromRow(Map<String, Object?> row) {
    return HabitScreeningEntry(
      id: row['id'] as int?,
      name: row['name'] as String,
      age: row['age'] as int,
      gender: Gender.values.firstWhere(
        (g) => g.name == (row['gender'] as String),
        orElse: () => Gender.other,
      ),
      state: row['state'] as String,
      district: row['district'] as String,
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
      createdAt: DateTime.parse(row['created_at'] as String),
      synced: (row['synced'] as int) == 1,
      remoteId: row['remote_id'] as String?,
    );
  }

  static ReproductiveRiskEntry _reproductiveFromRow(Map<String, Object?> row) {
    return ReproductiveRiskEntry(
      id: row['id'] as int?,
      age: row['age'] as int,
      ageAtFirstPeriod: row['age_at_first_period'] as int,
      irregularPeriods: (row['irregular_periods'] as int) == 1,
      ageAtFirstChildbirth: row['age_at_first_childbirth'] as int?,
      breastfeedingHistory: row['breastfeeding_history'] as String,
      familyHistory: (row['family_history'] as int) == 1,
      ethnicity: row['ethnicity'] as String,
      riskScore: row['risk_score'] as int,
      riskLevel: row['risk_level'] as String,
      createdAt: DateTime.parse(row['created_at'] as String),
      synced: (row['synced'] as int) == 1,
      remoteId: row['remote_id'] as String?,
    );
  }

  static Phq9Entry _phq9FromRow(Map<String, Object?> row) {
    final rawScores = (row['scores'] as String?) ?? '';
    final scores = rawScores
        .split(',')
        .where((s) => s.isNotEmpty)
        .map(int.parse)
        .toList();
    return Phq9Entry(
      id: row['id'] as int?,
      scores: scores,
      totalScore: row['total_score'] as int,
      severity: row['severity'] as String,
      createdAt: DateTime.parse(row['created_at'] as String),
      synced: (row['synced'] as int) == 1,
      remoteId: row['remote_id'] as String?,
    );
  }
}
