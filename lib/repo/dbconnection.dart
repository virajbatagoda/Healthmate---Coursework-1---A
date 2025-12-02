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
      ("CREATE TABLE IF NOT EXISTS health_records (userName TEXT PRIMARY KEY,date TEXT,steps real,calories real,water real)");
    await database.execute
      ("CREATE TABLE IF NOT EXISTS users (userName TEXT PRIMARY KEY,age real,bloodGrp TEXT,height real,weight real, password TEXT)");
  }

  //Insert Data to Health Records
  Future<int> insertHealthRecord(Map<String, dynamic> data) async {
    final Database db = await setDatabase();
    return await db.insert('health_records', data, conflictAlgorithm: ConflictAlgorithm.replace,);
  }

  //Insert Data to Users
  Future<int> insertUserRecord(Map<String, dynamic> data) async {
    final Database db = await setDatabase();
      return await db.insert('users', data,);
  }

  // Fetch all users
  Future<List<Map<String, dynamic>>> getUsers() async {
    final Database db = await setDatabase();
    return await db.query('users'); // SELECT * FROM users
  }

  // Fetch all health records
  Future<List<Map<String, dynamic>>> getHealthRecords() async {
    final Database db = await setDatabase();
    return await db.query('health_records'); // SELECT * FROM health_records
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
    return result.isNotEmpty; // true if user exists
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
    return result.first; // return the first match
  }
  return null; // no record found
}

}


