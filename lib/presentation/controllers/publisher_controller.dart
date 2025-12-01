import 'package:get/get.dart';
import '../../domain/entities/publisher.dart';
import '../../domain/entities/recommendation.dart';
import '../../domain/repositories/news_repository.dart';

class PublisherController extends GetxController {
  final NewsRepository repository;

  PublisherController({required this.repository});

  var isLoading = true.obs;
  // Folosim Entitatea 'Publisher', nu Modelul
  var publisher = Rxn<Publisher>();
  // Folosim Entitatea 'Recommendation'
  var publisherNews = <Recommendation>[].obs;

  Future<void> loadPublisher(String publisherName) async {
    try {
      isLoading.value = true;

      // 1. Căutăm publisher-ul în lista adusă de repository
      // (Dacă aveai un API real care dădea un singur publisher, făceai funcție separată)
      final allPublishers = await repository.getPublishers();

      final foundPublisher = allPublishers.firstWhere(
        (p) =>
            p.name.trim().toLowerCase() == publisherName.trim().toLowerCase(),
        orElse: () => throw Exception("Publisher not found"),
      );

      publisher.value = foundPublisher;

      // 2. Încărcăm știrile specifice acelui publisher
      final newsList = await repository.getNewsByPublisher(publisherName);
      publisherNews.assignAll(newsList);
    } catch (e) {
      print("Error loading publisher: $e");
      publisher.value = null;
      publisherNews.clear();
    } finally {
      isLoading.value = false;
    }
  }
}
