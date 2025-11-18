class NewsModel {
  final int id;
  final String category;
  final String title;
  final String publisher;
  final String publisherIcon;
  final String image;
  final String date;
  final bool isVerified;

  NewsModel({
    required this.id,
    required this.category,
    required this.title,
    required this.publisher,
    required this.publisherIcon,
    required this.image,
    required this.date,
    required this.isVerified,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      category: json['category'],
      title: json['title'],
      publisher: json['publisher'],
      publisherIcon: json['publisher_icon'],
      image: json['image'],
      date: json['date'],
      isVerified: json['is_verified'],
    );
  }
}
