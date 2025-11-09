import 'package:password_saver/models/password_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/theme_model.dart';

class DatabaseServices {
  static Database? _database;

  static final DatabaseServices instance = DatabaseServices._constructor();

  final String _tableName = "UserPasswords";
  final String _id = "id";
  final String _website = "website";
  final String _password = "password";

  final String _table2Name = "UserTheme";
  final String _id2 = "id";
  final String _theme = "theme";

  DatabaseServices._constructor();

   /*
  -----------------------------------------------------------------------
          CHECKING IF THERE'S A DATABASE INSTANCE CREATED ALREADY
  -----------------------------------------------------------------------
  */

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await getDatabase();
    return _database!;
  }

   /*
  -----------------------------------------------------------------------
                          CREATING THE DATABASE AND THE TABLES
  -----------------------------------------------------------------------
  */

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "application.db");
    final database = await openDatabase(
      databasePath,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          '''
            CREATE TABLE $_tableName (
              $_id INTEGER PRIMARY KEY,
              $_website TEXT NOT NULL,
              $_password TEXT NOT NULL
            )
          '''
        );

        db.execute(
          '''
            CREATE TABLE $_table2Name (
              $_id2 INTEGER PRIMARY KEY,
              $_theme INT NOT NULL
            )
          '''
        );
      }
    );

    return database;
  }
  
   /*
  -----------------------------------------------------------------------
                          PASSWORDS TABLE OPERATIONS
  -----------------------------------------------------------------------
  */

  // Insert
  void addPassword(String website, String password) async {
    final db = await database;

    await db.insert(
      _tableName, 
      {
        _website : website,
        _password : password,
      }
    );
  }

  // Select 
  Future<List<PasswordModel>> getPassword(String search) async {
    final db = await database;
    final List<Map> data;

    if (search == "ALL") {
      data = await db.query(_tableName);
    } else {
      data = await db.query(_tableName, where: 'website = ?', whereArgs: [search]);
    }

    List<PasswordModel> passwords = data.map(
      (e) => PasswordModel(
        id: e['id'] as int, 
        website: e['website'] as String, 
        password: e['password'] as String,
      ),
    ).toList();
    return passwords;
  }

  // Update
  void updatePassword(int id, String password) async {
    final db = await database;

    await db.update(
      _tableName,
      {
        _password : password
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete
  void deletePassword(String website) async {
    final db = await database;

    await db.delete(
      _tableName,
      where: 'website = ?',
      whereArgs: [website],
    );
  }

  /*
  -----------------------------------------------------------------------
                          THEME TABLE OPERATIONS
  -----------------------------------------------------------------------
  */

  // Insert
  void addTheme(int theme) async {
    final db = await database;

    await db.insert(
      _table2Name, 
      {
        _theme : theme,
      }
    );
  }

  // Update
  void updateTheme(int id, int theme) async {
    if(theme < 0 && theme > 1) return;

    final db = await database;

    await db.update(
      _table2Name,
      {
        _theme : theme
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Select
  Future<bool> getTheme(int option) async {
    final db = await database;
    final List<Map> data = await db.query(_table2Name);

    List<ThemeModel> hasData = data.map(
      (e) => ThemeModel(
        id: e['id'] as int, 
        theme: e['theme'] as int,
      ),
    ).toList();
    
    if(option == 0) {
      return hasData.isEmpty ? false : true;
    }
    return hasData.first.theme == 1 ? true : false; 
  }
}
 