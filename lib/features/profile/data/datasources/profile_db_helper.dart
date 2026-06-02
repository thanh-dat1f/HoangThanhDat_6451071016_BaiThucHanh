import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/profile_model.dart';

class ProfileDatabaseHelper {
  static final ProfileDatabaseHelper instance = ProfileDatabaseHelper._init();
  static Database? _database;

  ProfileDatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('profile_db.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // 1. Create profile_info table
    await db.execute('''
      CREATE TABLE profile_info (
        id INTEGER PRIMARY KEY,
        name TEXT,
        email TEXT,
        location TEXT,
        about_me TEXT,
        followers TEXT,
        following TEXT,
        avatar_url TEXT
      )
    ''');

    // 2. Create work_experience table
    await db.execute('''
      CREATE TABLE work_experience (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        company TEXT,
        duration TEXT
      )
    ''');

    // 3. Create education table
    await db.execute('''
      CREATE TABLE education (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        major TEXT,
        institution TEXT,
        duration TEXT
      )
    ''');

    // 4. Create skills table
    await db.execute('''
      CREATE TABLE skills (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT
      )
    ''');

    // 5. Create languages table
    await db.execute('''
      CREATE TABLE languages (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT
      )
    ''');

    // 6. Create appreciations table
    await db.execute('''
      CREATE TABLE appreciations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        award TEXT,
        year TEXT
      )
    ''');

    // Insert initial mock data
    await _insertInitialData(db);
  }

  Future<void> _insertInitialData(Database db) async {
    // Basic Profile Info
    await db.insert('profile_info', {
      'id': 1,
      'name': 'Nguyễn Văn A',
      'email': '62xxxxxx@utc2.edu.vn',
      'location': 'California, USA',
      'about_me': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Lectus id commodo egestas metus interdum dolor.',
      'followers': '120k',
      'following': '23k',
      'avatar_url': 'https://i.pravatar.cc/150?img=33',
    });

    // Work Experience
    await db.insert('work_experience', {
      'title': 'Manager',
      'company': 'Amazon Inc',
      'duration': 'Jan 2015 - Feb 2022 • 5 Years',
    });

    // Education
    await db.insert('education', {
      'major': 'Information Technology',
      'institution': 'University of Oxford',
      'duration': 'Sep 2010 - Aug 2013 • 3 Years',
    });

    // Skills
    final initialSkills = ['Leadership', 'Teamwork', 'Visionary', 'Target oriented', 'Consistent'];
    for (var skill in initialSkills) {
      await db.insert('skills', {'name': skill});
    }

    // Languages
    final initialLanguages = ['English', 'German', 'Spanish', 'Mandarin', 'Italy'];
    for (var lang in initialLanguages) {
      await db.insert('languages', {'name': lang});
    }

    // Appreciations
    await db.insert('appreciations', {
      'title': 'Wireless Symposium (RWS)',
      'award': 'Young Scientist',
      'year': '2014',
    });
  }

  // ────────────── CRUD Profile Info ──────────────
  Future<ProfileInfoModel?> getProfileInfo() async {
    final db = await database;
    final maps = await db.query('profile_info', where: 'id = ?', whereArgs: [1]);
    if (maps.isNotEmpty) {
      return ProfileInfoModel.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateProfileInfo(ProfileInfoModel info) async {
    final db = await database;
    return await db.update(
      'profile_info',
      info.toMap(),
      where: 'id = ?',
      whereArgs: [info.id],
    );
  }

  // ────────────── CRUD Work Experience ──────────────
  Future<List<WorkExperienceModel>> getWorkExperiences() async {
    final db = await database;
    final maps = await db.query('work_experience');
    return maps.map((e) => WorkExperienceModel.fromMap(e)).toList();
  }

  Future<int> insertWorkExperience(WorkExperienceModel exp) async {
    final db = await database;
    return await db.insert('work_experience', exp.toMap());
  }

  Future<int> updateWorkExperience(WorkExperienceModel exp) async {
    final db = await database;
    return await db.update(
      'work_experience',
      exp.toMap(),
      where: 'id = ?',
      whereArgs: [exp.id],
    );
  }

  Future<int> deleteWorkExperience(int id) async {
    final db = await database;
    return await db.delete(
      'work_experience',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ────────────── CRUD Education ──────────────
  Future<List<EducationModel>> getEducations() async {
    final db = await database;
    final maps = await db.query('education');
    return maps.map((e) => EducationModel.fromMap(e)).toList();
  }

  Future<int> insertEducation(EducationModel edu) async {
    final db = await database;
    return await db.insert('education', edu.toMap());
  }

  Future<int> updateEducation(EducationModel edu) async {
    final db = await database;
    return await db.update(
      'education',
      edu.toMap(),
      where: 'id = ?',
      whereArgs: [edu.id],
    );
  }

  Future<int> deleteEducation(int id) async {
    final db = await database;
    return await db.delete(
      'education',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ────────────── CRUD Skills ──────────────
  Future<List<SkillModel>> getSkills() async {
    final db = await database;
    final maps = await db.query('skills');
    return maps.map((e) => SkillModel.fromMap(e)).toList();
  }

  Future<int> insertSkill(SkillModel skill) async {
    final db = await database;
    return await db.insert('skills', skill.toMap());
  }

  Future<int> deleteSkill(int id) async {
    final db = await database;
    return await db.delete(
      'skills',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> updateSkillsList(List<String> skillNames) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('skills');
      for (var name in skillNames) {
        await txn.insert('skills', {'name': name});
      }
    });
  }

  // ────────────── CRUD Languages ──────────────
  Future<List<LanguageModel>> getLanguages() async {
    final db = await database;
    final maps = await db.query('languages');
    return maps.map((e) => LanguageModel.fromMap(e)).toList();
  }

  Future<int> insertLanguage(LanguageModel lang) async {
    final db = await database;
    return await db.insert('languages', lang.toMap());
  }

  Future<int> deleteLanguage(int id) async {
    final db = await database;
    return await db.delete(
      'languages',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> updateLanguagesList(List<String> langNames) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete('languages');
      for (var name in langNames) {
        await txn.insert('languages', {'name': name});
      }
    });
  }

  // ────────────── CRUD Appreciations ──────────────
  Future<List<AppreciationModel>> getAppreciations() async {
    final db = await database;
    final maps = await db.query('appreciations');
    return maps.map((e) => AppreciationModel.fromMap(e)).toList();
  }

  Future<int> insertAppreciation(AppreciationModel app) async {
    final db = await database;
    return await db.insert('appreciations', app.toMap());
  }

  Future<int> updateAppreciation(AppreciationModel app) async {
    final db = await database;
    return await db.update(
      'appreciations',
      app.toMap(),
      where: 'id = ?',
      whereArgs: [app.id],
    );
  }

  Future<int> deleteAppreciation(int id) async {
    final db = await database;
    return await db.delete(
      'appreciations',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
