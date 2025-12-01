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
}
