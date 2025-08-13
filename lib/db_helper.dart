import 'package:arrnotes_aplication/models/note.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Future<Database> getDatabase() async {
    final databasePath = await getDatabasesPath();
    return openDatabase(
      join(databasePath, 'notes.db'),
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT,       
            isSynced INTEGER DEFAULT 0
          )
        ''');
      },
      version: 1,
    ); 
  }

  static Future<void> insertNote(Note note) async {
    final db = await getDatabase();
    await db.insert('notes', note.toMap());
    print('Menyimpan: ${note.toMap()}');
  }

  static Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await getDatabase();
    final notes = await db.query('notes');
    print('Data yang diambil dari DB: $notes');
    return notes;
  }

  static Future<void> updateNote(Note note) async {
    final db = await getDatabase();
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
    print('Update: ${note.toMap()}');
  }

  static Future<void> deleteNote(int id) async {
    final db = await getDatabase();
    await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
    print('Hapus catatan id: $id');
  }
}