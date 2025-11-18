import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import '../models/news_model.dart';
import '../models/publisher_model.dart';
import '../models/recommendation_model.dart';
import 'package:get/get.dart';

class NewsController extends GetxController {
  List<NewsModel> _trendingNews = [];
  List<Recommendation> _recommendations = [];

  // Constructor async pentru a încărca datele
  NewsController();

  Future<void> loadNews() async {
    final String response = await rootBundle.loadString(
      'assets/data/news_app.json',
    );
    final data = json.decode(response);

    _trendingNews = (data['trending_news'] as List)
        .map((json) => NewsModel.fromJson(json))
        .toList();

    _recommendations = (data['recommendations'] as List)
        .map((json) => Recommendation.fromJson(json))
        .toList();
  }

  List<NewsModel> getTrendingNews() {
    return _trendingNews;
  }

  List<Recommendation> getRecommendations() {
    return _recommendations;
  }

  List<PublisherModel> publishers = [];

  Future<void> getPublishers() async {
    try {
      final data = await rootBundle.loadString("assets/data/news_app.json");
      final body = json.decode(data);

      publishers = List<PublisherModel>.from(
        body["publishers"].map((x) => PublisherModel.fromJson(x)),
      );

      update();
    } catch (e) {
      debugPrint("Error loading publishers: $e");
    }
  }
}
