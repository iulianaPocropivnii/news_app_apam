import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../widgets/home_page/trending_card.dart';
import '../widgets/app_bar/home_app_bar.dart';
import '../widgets/shared/news_post_card.dart';
// Asigură-te că importul către PublisherPage este corect:
import 'publisher_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final NewsController controller = Get.find<NewsController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Afișăm loader-ul dacă datele se încarcă
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      return Scaffold(
        appBar: const HomeAppBar(),
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 16),

            // Welcome Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome back, ${controller.userName.value}!",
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

            // Trending News Section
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

            // Trending List
            SizedBox(
              height: 320,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemCount: controller.trendingNews.length,
                itemBuilder: (context, index) =>
                    TrendingCard(news: controller.trendingNews[index]),
              ),
            ),

            const SizedBox(height: 24),

            // Recommendations Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Recommendation",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),

            // Recommendation List
            // Folosim spread operator (...) pentru a adăuga lista de widget-uri
            ...controller.recommendations.map((rec) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: NewsPostCard(
                  recommendation: rec,
                  actionType: NewsCardAction.follow,
                  onTapPublisher: () {
                    // Navigare către pagina publisher-ului
                    Get.to(() => PublisherPage(publisherName: rec.publisher));
                  },
                ),
              );
            }).toList(),

            const SizedBox(height: 16),
          ],
        ),
      );
    });
  }
}
