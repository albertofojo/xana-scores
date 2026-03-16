class Genre {
  final String id;
  final String name;
  final String? description;

  Genre({
    required this.id,
    required this.name,
    this.description,
  });

  factory Genre.fromJson(Map<String, dynamic> json) {
    return Genre(
      id: json['id'],
      name: json['name'],
      description: json['description'],
    );
  }
}
