import 'dart:convert';
import 'package:flutter/material.dart';
import '../../pages/publisher_page.dart';
import '../widgets/home_page/trending_card.dart';
import '../widgets/app_bar/home_app_bar.dart';
import '../widgets/shared/news_post_card.dart';

import '../models/news_model.dart';
import '../models/recommendation_model.dart';
import '../models/publisher_model.dart';

import 'package:flutter/services.dart' show rootBundle;

// În funcția ta async

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = true;
  String userName = '';
  List<NewsModel> trendingNews = [];
  List<Recommendation> recommendations = [];
  List<PublisherModel> publishers = [];

  @override
  void initState() {
    super.initState();
    loadJsonData();
  }

  Future<void> loadJsonData() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/news_app.json',
      );
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      setState(() {
        userName = jsonMap['user']?['name'] ?? '';

        trendingNews =
            (jsonMap['trending_news'] as List<dynamic>?)
                ?.map((e) => NewsModel.fromJson(e))
                .toList() ??
            [];

        recommendations =
            (jsonMap['recommendations'] as List<dynamic>?)
                ?.map((e) => Recommendation.fromJson(e))
                .toList() ??
            [];

        publishers =
            (jsonMap['publishers'] as List<dynamic>?)
                ?.map((e) => PublisherModel.fromJson(e))
                .toList() ??
            [];

        isLoading = false;
      });
    } catch (e) {
      // Dacă apare o eroare, afișăm un mesaj în consolă și folosim liste goale
      debugPrint('Error loading JSON data: $e');
      setState(() {
        trendingNews = [];
        recommendations = [];
        publishers = [];
        userName = '';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: const HomeAppBar(),
      body: BodyContent(
        userName: userName,
        trendingNews: trendingNews,
        recommendations: recommendations,
        publishers: publishers,
      ),
    );
  }
}

class BodyContent extends StatelessWidget {
  final String userName;
  final List<NewsModel> trendingNews;
  final List<Recommendation> recommendations;
  final List<PublisherModel> publishers;

  const BodyContent({
    super.key,
    required this.userName,
    required this.trendingNews,
    required this.recommendations,
    required this.publishers,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const SizedBox(height: 16),

        // Welcome Message
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome back, $userName!",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Discover a world of news that matters to you",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Trending News
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Trending news",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                "See all",
                style: TextStyle(fontSize: 16, color: Color(0xFF999999)),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 320,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemCount: trendingNews.length,
            itemBuilder: (context, index) {
              return TrendingCard(news: trendingNews[index]);
            },
          ),
        ),

        const SizedBox(height: 24),

        // Recommendations
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            "Recommendation",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 16),

        ...recommendations.map((rec) {
          // Caută publisher-ul asociat recomandării
          final publisher = publishers.firstWhere(
            (p) => p.name == rec.publisher,
            orElse: () => PublisherModel(
              username: rec.publisher,
              name: rec.publisher,
              verified: false,
              logo: "",
              bio: "",
              newsCount: "0",
              followers: "0",
              following: 0,
              isFollowing: false,
            ),
          );

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: NewsPostCard(
              recommendation: rec,
              actionType: NewsCardAction.follow, // <<< adaugă asta
              onTapPublisher: () {
                Navigator.pushNamed(
                  context,
                  '/publisher',
                  arguments: rec.publisher,
                );
              },
            ),
          );
        }),

        const SizedBox(height: 16),
      ],
    );
  }
}
