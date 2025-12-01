import '../../domain/entities/recommendation.dart';

class RecommendationModel extends Recommendation {
  RecommendationModel({
    required super.id,
    required super.publisher,
    required super.publisherIcon,
    required super.publisherVerified,
    required super.date,
    required super.title,
    required super.category,
    required super.isFollowing,
    required super.image,
  });

  factory RecommendationModel.fromJson(Map<String, dynamic> json) {
    return RecommendationModel(
      id: json['id'],
      publisher: json['publisher'] ?? '',
      publisherIcon: json['publisher_icon'] ?? '',
      publisherVerified: json['publisher_verified'] ?? false,
      date: json['date'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      isFollowing: json['is_following'] ?? false,
      image: json['image'] ?? '',
    );
  }
}
