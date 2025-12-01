import '../entities/news.dart';
import '../entities/recommendation.dart';
import '../entities/publisher.dart';

abstract class NewsRepository {
  Future<String> getUserName();
  Future<List<News>> getTrendingNews();
  Future<List<Recommendation>> getRecommendations();

  // Pentru pagina de detalii publisher
  Future<List<Publisher>> getPublishers();
  Future<List<Recommendation>> getNewsByPublisher(String publisherName);
}
