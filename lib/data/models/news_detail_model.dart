class NewsDetailModel {
  final int id;
  final String title;
  final String category;
  final String date;
  final String publisher;
  final bool publisherVerified;
  final String image;
  final int likes;
  final int comments;
  final int shares;
  final bool isBookmarked;

  NewsDetailModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.publisher,
    required this.publisherVerified,
    required this.image,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.isBookmarked,
  });

  factory NewsDetailModel.fromJson(Map<String, dynamic> json) {
    return NewsDetailModel(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      date: json['date'],
      publisher: json['publisher'],
      publisherVerified: json['publisher_verified'],
      image: json['image'],
      likes: json['stats']['likes'],
      comments: json['stats']['comments'],
      shares: json['stats']['shares'],
      isBookmarked: json['is_bookmarked'],
    );
  }
}
