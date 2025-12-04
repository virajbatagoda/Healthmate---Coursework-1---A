import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class Dbconnection {
  setDatabase() async {

    var directory = await getApplicationDocumentsDirectory();
    var path = join(directory.path,'db_healthmate');
    var database = await openDatabase(path, version: 1, onCreate: _onCreatingDatabase);
    return database;
  }
  _onCreatingDatabase(Database database, int version) async {
    await database.execute
      ("CREATE TABLE IF NOT EXISTS health_records (userName TEXT,date TEXT,steps real,calories real,water real,PRIMARY KEY (userName, date))");
    await database.execute
      ("CREATE TABLE IF NOT EXISTS users (userName TEXT PRIMARY KEY,age real,bloodGrp TEXT,height real,weight real, password TEXT)");
  }

  //Insert Data to Health Records
  Future<String> insertHealthRecord(Map<String, dynamic> data) async {
    final Database db = await setDatabase();
    String username = data['username'];
    String date = data['date'];

    // Check if a record already exists for this user and date
    List<Map<String, dynamic>> existing = await db.query(
      'health_records',
      where: 'userName = ? AND date = ?',
      whereArgs: [username, date],
    );

    if (existing.isNotEmpty) {
      return 'exists';
    } else {
      await db.insert(
        'health_records',
        data,
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
      return 'inserted';
    }
  }

  //Insert Data to Users
  Future<int> insertUserRecord(Map<String, dynamic> data) async {
    final Database db = await setDatabase();
      return await db.insert('users', data,);
  }

  // Fetch all users
  Future<List<Map<String, dynamic>>> getUsers() async {
    final Database db = await setDatabase();
    return await db.query('users');
  }

  // Fetch all health records
  Future<List<Map<String, dynamic>>> getHealthRecords() async {
    final Database db = await setDatabase();
    return await db.query('health_records');
  }

  //Print Users
  Future<void> printUsers() async {
    Dbconnection db = Dbconnection();
    List<Map<String, dynamic>> users = await db.getUsers();
    print('Users in DB: $users');
  }

  //Print Health Records
  Future<void> printRecords() async {
    Dbconnection db = Dbconnection();
    List<Map<String, dynamic>> health_records = await db.getHealthRecords();
    print('Records in DB: $health_records');
  }

  // Check user Login & Password
  Future<bool> checkUserCredentials(String username, String password) async {
    final Database db = await setDatabase();
    List<Map<String, dynamic>> result = await db.query(
      'users',
      where: 'userName = ? AND password = ?',
      whereArgs: [username, password],
    );
    return result.isNotEmpty;
  }

  Future<int> updateHealthRecord(String username, String date, Map<String, dynamic> data) async {
    final Database db = await setDatabase();

    return await db.update(
      'health_records',
      data,
      where: 'userName = ? AND date = ?',
      whereArgs: [username, date],
    );
  }

  // Delete Health Record by userName and date
  Future<int> deleteHealthRecord(String username, String date) async {
    final Database db = await setDatabase();

    return await db.delete(
      'health_records',
      where: 'userName = ? AND date = ?',
      whereArgs: [username, date],
    );
  }

  Future<Map<String, dynamic>?> getHealthRecordByDate(String username, String date) async {
    final db = await setDatabase();
    List<Map<String, dynamic>> result = await db.query(
      'health_records',
      where: 'userName = ? AND date = ?',
      whereArgs: [username, date],
    );

    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  } 

  //Check username in DB
  Future<bool> checkUsernameExists(String username) async {
  final db = await setDatabase();

  List<Map<String, dynamic>> result = await db.query(
    'users',
    where: 'userName = ?',
    whereArgs: [username],
  );

  return result.isNotEmpty;
}

}


