import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsRemoteDataSource {
  // 🔥 AM INVERSAT LINK-URILE AICI:

  // Link-ul care se termină în 36 conține User și Trending -> Este pentru HOME
  final String homeApiUrl = "https://api.npoint.io/a9d0ea941fd27a3f3e36";

  // Link-ul care se termină în 43 conține Publishers și News -> Este pentru DETAILS
  final String detailsApiUrl = "https://api.npoint.io/e570dc7072c828c65f43";

  // Metoda pentru a lua tot JSON-ul mare de Home Page
  Future<Map<String, dynamic>> fetchHomeData() async {
    try {
      final response = await http.get(Uri.parse(homeApiUrl));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Failed to load home data");
      }
    } catch (e) {
      throw Exception("Network Error: $e");
    }
  }

  // Metoda pentru detalii (Publishers)
  Future<Map<String, dynamic>> fetchDetailsData() async {
    try {
      final response = await http.get(Uri.parse(detailsApiUrl));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Failed to load details");
      }
    } catch (e) {
      throw Exception("Network Error Details: $e");
    }
  }
}
