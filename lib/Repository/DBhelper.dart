import 'dart:io' as io;

import 'package:my_diary_app/Model/photo.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {

  static Database ? _db;
  static const String ID = 'id';
  static const String PHOTO_NAME = 'photoName';
  static const String TABLE = 'photosTable';
  static const String DB_NAME = 'photos.db';

  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    }
    _db = await initDB();
    return _db!;
  }

  initDB()async{
    io.Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, DB_NAME);
    var db = await openDatabase(path, version: 1, onCreate: _onCreate);
    return db;
  }

  _onCreate(Database db, int version) async {
    await db.execute(
        'CREATE TABLE $TABLE ($ID INTEGER PRIMARY KEY, $PHOTO_NAME TEXT)');
  }

  Future<Photo> save(Photo photo) async {
    var dbClient = await db;
    photo.id = await dbClient.insert(TABLE, photo.toMap());
    return photo;
  }

  Future <List<Photo>> getPhotos() async {
    var dbClient = await db;
    List<Map> maps = await dbClient.query(TABLE, columns: [ID, PHOTO_NAME]);
    List<Photo> photos = [];
    if (maps.isNotEmpty) {
      for (var map in maps) {
        photos.add(Photo.fromMap(map as Map<String, dynamic>));
      }
    }
    return photos;
  }
  Future close() async {
    var dbClient = await db;
    dbClient.close();
  }
}