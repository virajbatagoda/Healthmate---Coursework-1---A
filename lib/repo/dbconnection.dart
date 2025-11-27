// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import 'package:path_provider/path_provider.dart';

// class Dbconnection {
//   setDatabase() async {
//     var directory = await getApplicationDocumentsDirectory();
//     var path = join(directory.path,'db_healthmate');
//     var database = await openDatabase(path, version: 1, onCreate: _onCreatingDatabase);
//     return database; 
//   }

//   _onCreatingDatabase(Database database, int version) async {
//     await database.execute
//     ("CREATE TABLE health_records (id INTEGER PRIMARY KEY,date TEXT,steps INTEGER,calories INTEGER,water INTEGER)");
//   }
// }