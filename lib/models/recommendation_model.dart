class Recommendation {
  final int id;
  final String publisher;
  final String publisherIcon;
  final bool publisherVerified;
  final String date;
  final String title;
  final String category;
  final bool isFollowing;
  final String image;

  Recommendation({
    required this.id,
    required this.publisher,
    required this.publisherIcon,
    required this.publisherVerified,
    required this.date,
    required this.title,
    required this.category,
    required this.isFollowing,
    required this.image,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      id: json['id'],
      publisher: json['publisher'] ?? '',
      publisherIcon: json['publisher_icon'] ?? '', // default gol
      publisherVerified: json['publisher_verified'] ?? false, // default false
      date: json['date'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      isFollowing: json['is_following'] ?? false, // default false
      image: json['image'] ?? '',
    );
  }
}
