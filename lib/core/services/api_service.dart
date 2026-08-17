import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../features/topics/models/topic_model.dart';

class ApiService {
  // Mock endpoint serving online assignment topics
  static const String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  Future<List<Topic>> fetchOnlineTopics() async {
    try {
      final response = await http.get(Uri.parse(baseUrl)).timeout(
        const Duration(seconds: 10),
      );

      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        // Mapping API response to Topic model
        return body
            .take(15)
            .map((dynamic item) => Topic(
          id: item['id'].toString(),
          title: item['title'].toString().capitalized(),
          category: 'REST API Fetch',
        ))
            .toList();
      } else {
        throw Exception('Failed to load topics from API');
      }
    } catch (e) {
      rethrow;
    }
  }
}

extension StringExtension on String {
  String capitalized() {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}