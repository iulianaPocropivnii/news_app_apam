import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/publisher_controller.dart';
import '../widgets/publisher_page/publisher_header.dart';
import '../widgets/publisher_page/news_section_header.dart';
import '../widgets/shared/news_post_card.dart';

class PublisherPage extends StatelessWidget {
  final String publisherName;
  final PublisherController controller = Get.put(PublisherController());

  PublisherPage({super.key, required this.publisherName}) {
    controller.loadPublisher(publisherName);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      if (controller.publisher.value == null) {
        return const Scaffold(body: Center(child: Text("Publisher not found")));
      }

      return Scaffold(
        appBar: AppBar(title: Text(controller.publisher.value!.name)),
        body: ListView(
          children: [
            // Publisher Header
            PublisherHeader(publisher: controller.publisher.value!),
            const SizedBox(height: 24),

            // Section Header
            NewsSectionHeader(publisherName: controller.publisher.value!.name),
            const SizedBox(height: 16),

            // News list
            if (controller.publisherNews.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Center(
                  child: Text("No news available for this publisher"),
                ),
              )
            else
              ...controller.publisherNews.map(
                (news) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: NewsPostCard(
                    recommendation: news,
                    actionType: NewsCardAction.follow,
                    onTapPublisher: () {
                      // Get.toNamed('/publisher', arguments: news.publisher);
                    },
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}
