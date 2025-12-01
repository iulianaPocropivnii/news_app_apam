import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/publisher_controller.dart';
import '../controllers/news_controller.dart'; // Importăm pentru a găsi repository-ul deja existent
import '../widgets/publisher_page/publisher_header.dart';
import '../widgets/publisher_page/news_section_header.dart';
import '../widgets/shared/news_post_card.dart';

class PublisherPage extends StatelessWidget {
  final String publisherName;
  late final PublisherController controller;

  PublisherPage({super.key, required this.publisherName}) {
    // 🔥 TRICK: Refolosim repository-ul care este deja în NewsController
    // (sau îl putem găsi prin Get.find<NewsRepositoryImpl> dacă l-am fi pus separat)

    // Găsim instanța NewsController existentă
    final newsController = Get.find<NewsController>();

    // Creăm PublisherController folosind repository-ul din NewsController
    controller = Get.put(
      PublisherController(repository: newsController.repository),
      tag:
          publisherName, // Tag unic ca să putem deschide mai mulți publisheri diferiți
    );

    controller.loadPublisher(publisherName);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }

      if (controller.publisher.value == null) {
        return Scaffold(
          appBar: AppBar(),
          body: const Center(child: Text("Publisher not found")),
        );
      }

      final pub = controller.publisher.value!;

      return Scaffold(
        appBar: AppBar(
          title: Text(pub.name),
        ), // Poți folosi PublisherAppBar-ul tău custom
        body: ListView(
          children: [
            // Publisher Header (trebuie să accepte Entity Publisher)
            PublisherHeader(publisher: pub),
            const SizedBox(height: 24),

            // Section Header
            NewsSectionHeader(publisherName: pub.name),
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
                      // Suntem deja pe pagina publisherului, nu facem nimic sau reload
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
