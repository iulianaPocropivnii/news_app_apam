import '../../domain/entities/news.dart';

class NewsModel extends News {
  NewsModel({
    required super.id,
    required super.category,
    required super.title,
    required super.publisher,
    required super.publisherIcon,
    required super.image,
    required super.date,
    required super.isVerified,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      category: json['category'] ?? 'General',
      title: json['title'] ?? '',
      publisher: json['publisher'] ?? '',
      publisherIcon: json['publisher_icon'] ?? '',
      image: json['image'] ?? '',
      date: json['date'] ?? '',
      isVerified: json['is_verified'] ?? false,
    );
  }
}
