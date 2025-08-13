import 'package:arrnotes_aplication/db_helper.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/note.dart';

class NoteRepository {
  Future<List<Note>> fetchNotes() async {
    final db = await DBHelper.getDatabase();
    final maps = await db.query('notes');
    return maps.isNotEmpty
        ? maps.map((map) => Note.fromMap(map)).toList()
        : [];
  }

  // untuk menambahkan catatan baru (terhubung ke SQLite)
  Future<void> addNote(Note note) async {
    final db = await DBHelper.getDatabase();
    await db.insert('notes', note.toMap());
  }

  Future<void> updateNote(Note note) async {
    final db = await DBHelper.getDatabase();
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }


  Future<void> deleteNote(int id) async {
    final db = await DBHelper.getDatabase();
    await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  
  Future<void> syncNotes() async {
    final db = await DBHelper.getDatabase();
    final unsyncedNotes = await db.query('notes', where: 'isSynced = 0');

    for (var noteMap in unsyncedNotes) {
      final note = Note.fromMap(noteMap);
      final response = await http.post(
        Uri.parse('https://your-api.com/notes'), 
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'title': note.title,
          'content': note.content,
        }),
      );

      if (response.statusCode == 201) {
        await db.update(
          'notes',
          {'isSynced': 1},
          where: 'id = ?',
          whereArgs: [note.id],
        );
      }
    }
  }
}
