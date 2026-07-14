// models/course.dart
class Course {
  final int id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;
  final String simulationUrl;
  final double rating;

  Course({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
    required this.simulationUrl,
    required this.rating,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      imageUrl: json['imageUrl'],
      simulationUrl: json['simulationUrl'],
      rating: json['rating'].toDouble(),
    );
  }
}
