class ThreadModel {
  final int id;
  final String title;
  final String body;
  final DateTime? createdAt;

  ThreadModel({
    required this.id,
    required this.title,
    required this.body,
    this.createdAt,
  });

  factory ThreadModel.fromMap(Map<String, dynamic> json) => ThreadModel(
    id: json["id"],
    title: json["title"],
    body: json["body"],
    createdAt: DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toMap() => {"id": id, "title": title, "body": body};
}
