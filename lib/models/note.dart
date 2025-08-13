class Note {
  final int? id;
  final String title;
  final String content;
  final bool isSynced;

  Note({
    this.id,
    required this.title,
    required this.content,
    this.isSynced = false,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      isSynced: map['isSynced'] == 1,
    );
  }

  // Konversi dari Note ke Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'isSynced': isSynced ? 1 : 0,
    };
  }
}
