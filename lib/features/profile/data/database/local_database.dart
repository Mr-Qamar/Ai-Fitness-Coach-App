import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalDatabase {
  static final LocalDatabase _instance = LocalDatabase._internal();
  factory LocalDatabase() => _instance;
  LocalDatabase._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'user_data.db');
    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // User profile data table
    await db.execute('''
      CREATE TABLE user_profile(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT UNIQUE NOT NULL,
        weight REAL DEFAULT 0.0,
        height_feet INTEGER DEFAULT 0,
        height_inches INTEGER DEFAULT 0,
        bmi REAL DEFAULT 0.0,
        created_at INTEGER,
        updated_at INTEGER
      )
    ''');

    // Weekly schedule table
    await db.execute('''
      CREATE TABLE weekly_schedule(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT NOT NULL,
        week_start_date INTEGER NOT NULL,
        exercise_category TEXT NOT NULL,
        is_completed INTEGER DEFAULT 0,
        created_at INTEGER,
        updated_at INTEGER,
        UNIQUE(user_id, week_start_date, exercise_category)
      )
    ''');

    // Meal tracking table
    await db.execute('''
      CREATE TABLE meal_tracking(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT NOT NULL,
        category TEXT NOT NULL,
        day INTEGER NOT NULL,
        meal_type TEXT NOT NULL,
        is_completed INTEGER DEFAULT 0,
        completed_at INTEGER,
        created_at INTEGER,
        updated_at INTEGER,
        UNIQUE(user_id, category, day, meal_type)
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add meal tracking table for version 2
      await db.execute('''
        CREATE TABLE IF NOT EXISTS meal_tracking(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id TEXT NOT NULL,
          category TEXT NOT NULL,
          day INTEGER NOT NULL,
          meal_type TEXT NOT NULL,
          is_completed INTEGER DEFAULT 0,
          completed_at INTEGER,
          created_at INTEGER,
          updated_at INTEGER,
          UNIQUE(user_id, category, day, meal_type)
        )
      ''');
    }
    if (oldVersion < 3) {
      // Add BMI column for version 3
      try {
        await db.execute('ALTER TABLE user_profile ADD COLUMN bmi REAL DEFAULT 0.0');
      } catch (e) {
        // Column might already exist
        print('Error adding BMI column: $e');
      }
    }
  }

  // User Profile Methods
  Future<void> saveUserProfile({
    required String userId,
    double? weight,
    int? heightFeet,
    int? heightInches,
    double? bmi,
  }) async {
    final db = await database;
    final now = DateTime.now().millisecondsSinceEpoch;

    await db.insert(
      'user_profile',
      {
        'user_id': userId,
        'weight': weight ?? 0.0,
        'height_feet': heightFeet ?? 0,
        'height_inches': heightInches ?? 0,
        'bmi': bmi ?? 0.0,
        'created_at': now,
        'updated_at': now,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'user_profile',
      where: 'user_id = ?',
      whereArgs: [userId],
    );

    if (maps.isEmpty) return null;
    return maps.first;
  }

  Future<void> updateUserWeight(String userId, double weight) async {
    final db = await database;
    await db.update(
      'user_profile',
      {
        'weight': weight,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  Future<void> updateUserHeight(
    String userId,
    int heightFeet,
    int heightInches,
  ) async {
    final db = await database;
    await db.update(
      'user_profile',
      {
        'height_feet': heightFeet,
        'height_inches': heightInches,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  Future<void> updateUserBMI(String userId, double bmi) async {
    final db = await database;
    await db.update(
      'user_profile',
      {
        'bmi': bmi,
        'updated_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'user_id = ?',
      whereArgs: [userId],
    );
  }

  // Schedule Methods
  Future<void> saveScheduleStatus({
    required String userId,
    required DateTime weekStartDate,
    required String exerciseCategory,
    required bool isCompleted,
  }) async {
    final db = await database;
    final now = DateTime.now().millisecondsSinceEpoch;
    final weekStart = weekStartDate.millisecondsSinceEpoch;

    await db.insert(
      'weekly_schedule',
      {
        'user_id': userId,
        'week_start_date': weekStart,
        'exercise_category': exerciseCategory,
        'is_completed': isCompleted ? 1 : 0,
        'created_at': now,
        'updated_at': now,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<String, bool>> getScheduleStatus(
    String userId,
    DateTime weekStartDate,
  ) async {
    final db = await database;
    final weekStart = weekStartDate.millisecondsSinceEpoch;

    final List<Map<String, dynamic>> maps = await db.query(
      'weekly_schedule',
      where: 'user_id = ? AND week_start_date = ?',
      whereArgs: [userId, weekStart],
    );

    final Map<String, bool> schedule = {};
    for (var map in maps) {
      schedule[map['exercise_category']] = map['is_completed'] == 1;
    }

    return schedule;
  }

  Future<DateTime?> getCurrentWeekStartDate(String userId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'weekly_schedule',
      columns: ['week_start_date'],
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'week_start_date DESC',
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return DateTime.fromMillisecondsSinceEpoch(maps.first['week_start_date']);
  }

  Future<void> deleteScheduleForWeek(String userId, DateTime weekStartDate) async {
    final db = await database;
    final weekStart = weekStartDate.millisecondsSinceEpoch;
    await db.delete(
      'weekly_schedule',
      where: 'user_id = ? AND week_start_date = ?',
      whereArgs: [userId, weekStart],
    );
  }

  Future<void> clearAllUserData(String userId) async {
    final db = await database;
    await db.delete('user_profile', where: 'user_id = ?', whereArgs: [userId]);
    await db.delete('weekly_schedule', where: 'user_id = ?', whereArgs: [userId]);
    await db.delete('meal_tracking', where: 'user_id = ?', whereArgs: [userId]);
  }

  // Meal Tracking Methods
  Future<void> markMealCompleted({
    required String userId,
    required String category,
    required int day,
    required String mealType,
    required bool isCompleted,
  }) async {
    final db = await database;
    final now = DateTime.now().millisecondsSinceEpoch;

    await db.insert(
      'meal_tracking',
      {
        'user_id': userId,
        'category': category,
        'day': day,
        'meal_type': mealType.toLowerCase(),
        'is_completed': isCompleted ? 1 : 0,
        'completed_at': isCompleted ? now : null,
        'created_at': now,
        'updated_at': now,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<bool> isMealCompleted({
    required String userId,
    required String category,
    required int day,
    required String mealType,
  }) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'meal_tracking',
      where: 'user_id = ? AND category = ? AND day = ? AND meal_type = ?',
      whereArgs: [userId, category, day, mealType.toLowerCase()],
    );

    if (maps.isEmpty) return false;
    return maps.first['is_completed'] == 1;
  }

  Future<Map<String, bool>> getDayMealStatus({
    required String userId,
    required String category,
    required int day,
  }) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'meal_tracking',
      where: 'user_id = ? AND category = ? AND day = ?',
      whereArgs: [userId, category, day],
    );

    final Map<String, bool> mealStatus = {};
    for (var map in maps) {
      mealStatus[map['meal_type']] = map['is_completed'] == 1;
    }

    return mealStatus;
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

