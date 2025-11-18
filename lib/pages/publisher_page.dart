import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/publisher_model.dart';
import '../models/recommendation_model.dart';
import '../widgets/publisher_page/publisher_header.dart';
import '../widgets/publisher_page/news_section_header.dart';
import '../widgets/shared/news_post_card.dart';

class PublisherPage extends StatefulWidget {
  final String publisherName;

  const PublisherPage({super.key, required this.publisherName});

  @override
  State<PublisherPage> createState() => _PublisherPageState();
}

class _PublisherPageState extends State<PublisherPage> {
  PublisherModel? publisher;
  List<Recommendation> publisherNews = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPublisherData();
  }

  Future<void> loadPublisherData() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/news_app_details.json',
      );
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      // Load publishers
      final List<dynamic> publishersJson = jsonData['publishers'] ?? [];
      final dynamic publisherJson = publishersJson.firstWhere(
        (p) => p['name'] == widget.publisherName,
        orElse: () => null,
      );

      if (publisherJson != null) {
        publisher = PublisherModel(
          username: publisherJson['username'] ?? '',
          name: publisherJson['name'] ?? '',
          verified: publisherJson['verified'] ?? false,
          logo: publisherJson['logo'] ?? '',
          bio: publisherJson['bio'] ?? '',
          newsCount: publisherJson['stats']?['news_count'] ?? '0',
          followers: publisherJson['stats']?['followers'] ?? '0',
          following: publisherJson['stats']?['following'] ?? 0,
          isFollowing: publisherJson['is_following'] ?? false,
        );
      }

      // Load news
      final List<dynamic> newsJson = jsonData['news'] ?? [];
      publisherNews = newsJson
          .map((n) => Recommendation.fromJson(n))
          .where((n) => n.publisher == widget.publisherName)
          .toList();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading publisher data: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (publisher == null) {
      return const Scaffold(body: Center(child: Text("Publisher not found")));
    }

    return Scaffold(
      appBar: AppBar(title: Text(publisher!.name)),
      body: ListView(
        children: [
          PublisherHeader(publisher: publisher!),
          const SizedBox(height: 24),
          NewsSectionHeader(publisherName: publisher!.name),
          const SizedBox(height: 16),
          if (publisherNews.isEmpty)
            const Center(child: Text("No news available for this publisher")),
          ...publisherNews.map(
            (news) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: NewsPostCard(recommendation: news, onTapPublisher: () {}),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
