import '../../domain/entities/publisher.dart';

class PublisherModelDto extends Publisher {
  PublisherModelDto({
    required super.username,
    required super.name,
    required super.verified,
    required super.logo,
    required super.bio,
    required super.newsCount,
    required super.followers,
    required super.following,
    required super.isFollowing,
  });

  factory PublisherModelDto.fromJson(Map<String, dynamic> json) {
    return PublisherModelDto(
      username: json['username'] ?? '',
      name: json['name'] ?? '',
      verified: json['verified'] ?? false,
      logo: json['logo'] ?? '',
      bio: json['bio'] ?? '',
      newsCount: json['stats']?['news_count'] ?? '0',
      followers: json['stats']?['followers'] ?? '0',
      following: json['stats']?['following'] ?? 0,
      isFollowing: json['is_following'] ?? false,
    );
  }
}
