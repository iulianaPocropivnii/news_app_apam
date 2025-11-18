import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/news_model.dart';
import '../models/publisher_model.dart';
import '../models/recommendation_model.dart';

class NewsController extends GetxController {
  var isLoading = true.obs;

  var userName = ''.obs;
  var trendingNews = <NewsModel>[].obs;
  var recommendations = <Recommendation>[].obs;
  var publishers = <PublisherModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNews();
  }

  Future<void> loadNews() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/news_app.json',
      );
      final Map<String, dynamic> jsonMap = json.decode(jsonString);

      userName.value = jsonMap['user']?['name'] ?? '';

      trendingNews.value =
          (jsonMap['trending_news'] as List<dynamic>?)
              ?.map((e) => NewsModel.fromJson(e))
              .toList() ??
          [];

      recommendations.value =
          (jsonMap['recommendations'] as List<dynamic>?)
              ?.map((e) => Recommendation.fromJson(e))
              .toList() ??
          [];

      publishers.value =
          (jsonMap['publishers'] as List<dynamic>?)
              ?.map((e) => PublisherModel.fromJson(e))
              .toList() ??
          [];
    } catch (e) {
      trendingNews.clear();
      recommendations.clear();
      publishers.clear();
      userName.value = '';
      print('Error loading JSON data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  PublisherModel getPublisherByName(String name) {
    return publishers.firstWhere(
      (p) => p.name == name,
      orElse: () => PublisherModel(
        username: name,
        name: name,
        verified: false,
        logo: '',
        bio: '',
        newsCount: '0',
        followers: '0',
        following: 0,
        isFollowing: false,
      ),
    );
  }

  List<Recommendation> getPublisherNews(String publisherName) {
    return recommendations.where((n) => n.publisher == publisherName).toList();
  }
}
