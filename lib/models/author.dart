class Author {
  final String id;
  final String name;
  final String? biography;

  Author({
    required this.id,
    required this.name,
    this.biography,
  });

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'],
      name: json['name'],
      biography: json['biography'],
    );
  }
}
