import 'package:get/get.dart';
import '../../domain/entities/news.dart';
import '../../domain/entities/recommendation.dart';
import '../../domain/entities/publisher.dart';
import '../../domain/repositories/news_repository.dart';

class NewsController extends GetxController {
  // Injectăm interfața (nu implementarea directă)
  final NewsRepository repository;

  NewsController({required this.repository});

  var isLoading = true.obs;
  var userName = ''.obs;
  var trendingNews = <News>[].obs;
  var recommendations = <Recommendation>[].obs;
  var publishers = <Publisher>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    try {
      isLoading.value = true;

      // Folosim Future.wait pentru a le încărca pe toate în paralel (mai rapid)
      final results = await Future.wait([
        repository.getUserName(),
        repository.getTrendingNews(),
        repository.getRecommendations(),
        repository
            .getPublishers(), // Încărcăm și publisherii pentru a avea info
      ]);

      userName.value = results[0] as String;
      trendingNews.value = results[1] as List<News>;
      recommendations.value = results[2] as List<Recommendation>;
      publishers.value = results[3] as List<Publisher>;
    } catch (e) {
      print("Error loading data: $e");
      Get.snackbar("Error", "Check your internet connection");
    } finally {
      isLoading.value = false;
    }
  }

  // Funcție helper pentru UI
  Publisher getPublisherByName(String name) {
    return publishers.firstWhere(
      (p) => p.name.trim().toLowerCase() == name.trim().toLowerCase(),
      orElse: () => Publisher(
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
}
