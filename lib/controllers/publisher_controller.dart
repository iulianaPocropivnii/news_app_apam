import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/publisher_model.dart';
import '../models/recommendation_model.dart';

class PublisherController extends GetxController {
  var isLoading = true.obs;
  var publisher = Rxn<PublisherModel>();
  var publisherNews = <Recommendation>[].obs;

  Future<void> loadPublisher(String publisherName) async {
    try {
      isLoading.value = true;

      final jsonString = await rootBundle.loadString(
        'assets/data/news_app_details.json',
      );
      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      // Load publisher
      final List<dynamic> publishersJson = jsonData['publishers'] ?? [];
      final dynamic publisherJson = publishersJson.firstWhere(
        (p) =>
            (p['name'] as String).trim().toLowerCase() ==
            publisherName.trim().toLowerCase(),
        orElse: () => null,
      );

      if (publisherJson != null) {
        publisher.value = PublisherModel(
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
      publisherNews.value = newsJson
          .map((n) => Recommendation.fromJson(n))
          .where(
            (n) =>
                n.publisher.trim().toLowerCase() ==
                publisherName.trim().toLowerCase(),
          )
          .toList();
    } catch (e) {
      publisher.value = null;
      publisherNews.clear();
      print("Error loading publisher data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
