class PublisherModel {
  final String username;
  final String name;
  final bool verified;
  final String logo;
  final String bio;
  final String newsCount;
  final String followers;
  final int following;
  final bool isFollowing;

  PublisherModel({
    required this.username,
    required this.name,
    this.verified = false,
    this.logo = '',
    this.bio = '',
    this.newsCount = '0',
    this.followers = '0',
    this.following = 0,
    this.isFollowing = false,
  });

  factory PublisherModel.fromJson(Map<String, dynamic> json) {
    return PublisherModel(
      username: json['username'],
      name: json['name'],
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
