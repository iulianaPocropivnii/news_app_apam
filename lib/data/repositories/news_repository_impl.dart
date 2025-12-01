import '../../domain/entities/news.dart';
import '../../domain/entities/recommendation.dart';
import '../../domain/entities/publisher.dart';
import '../../domain/repositories/news_repository.dart';
import '../datasources/news_remote_datasource.dart';
import '../models/news_model.dart';
import '../models/recommendation_model.dart';
import '../models/publisher_model.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  // Vom ține datele în cache simplu pentru a nu face request la fiecare funcție,
  // deoarece API-ul tău returnează totul într-un singur JSON mare.
  Map<String, dynamic>? _homeCache;
  Map<String, dynamic>? _detailsCache;

  Future<void> _ensureHomeDataLoaded() async {
    if (_homeCache == null) {
      _homeCache = await remoteDataSource.fetchHomeData();
    }
  }

  Future<void> _ensureDetailsDataLoaded() async {
    if (_detailsCache == null) {
      _detailsCache = await remoteDataSource.fetchDetailsData();
    }
  }

  @override
  Future<String> getUserName() async {
    await _ensureHomeDataLoaded();
    return _homeCache?['user']?['name'] ?? 'Guest';
  }

  @override
  Future<List<News>> getTrendingNews() async {
    await _ensureHomeDataLoaded();
    final List<dynamic> list = _homeCache?['trending_news'] ?? [];
    return list.map((e) => NewsModel.fromJson(e)).toList();
  }

  @override
  Future<List<Recommendation>> getRecommendations() async {
    await _ensureHomeDataLoaded();
    final List<dynamic> list = _homeCache?['recommendations'] ?? [];
    return list.map((e) => RecommendationModel.fromJson(e)).toList();
  }

  @override
  Future<List<Publisher>> getPublishers() async {
    await _ensureDetailsDataLoaded();
    final List<dynamic> list = _detailsCache?['publishers'] ?? [];
    return list.map((e) => PublisherModelDto.fromJson(e)).toList();
  }

  @override
  Future<List<Recommendation>> getNewsByPublisher(String publisherName) async {
    await _ensureDetailsDataLoaded();
    final List<dynamic> allNews = _detailsCache?['news'] ?? [];

    // Filtrăm local pentru că JSON-ul returnează toate știrile
    return allNews
        .map(
          (e) => RecommendationModel.fromJson(e),
        ) // Folosim RecModel pt că structura e similară
        .where((n) => n.publisher.toLowerCase() == publisherName.toLowerCase())
        .toList();
  }
}
