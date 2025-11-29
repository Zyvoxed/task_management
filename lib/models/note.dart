class Note {
  final String id;
  final String title;
  final String text;
  final bool completed;
  final int createdAt;

  Note({
    required this.id,
    required this.title,
    required this.text,
    this.completed = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'text': text,
    'completed': completed,
    'createdAt': createdAt,
  };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
    id: json['id'],
    title: json['title'],
    text: json['text'],
    completed: json['completed'],
    createdAt: json['createdAt'],
  );

  Note copyWith({String? title, String? text, bool? completed}) {
    return Note(
      id: this.id,
      title: title ?? this.title,
      text: text ?? this.text,
      completed: completed ?? this.completed,
      createdAt: this.createdAt,
    );
  }
}
