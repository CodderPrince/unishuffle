import 'package:get/get.dart';
import '../models/topic_model.dart';
import '../../../core/services/api_service.dart';

class TopicController extends GetxController {
  var localTopics = <Topic>[].obs;
  var apiTopics = <Topic>[].obs;

  var isLoading = false.obs;
  var isError = false.obs;
  var errorMessage = ''.obs;

  final ApiService _apiService = ApiService();

  void addLocalTopic(String title) {
    if (title.trim().isEmpty) return;
    localTopics.add(Topic(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
    ));
  }

  void removeTopic(String id) {
    localTopics.removeWhere((t) => t.id == id);
  }

  Future<void> fetchOnlineTopics() async {
    try {
      isLoading.value = true;
      isError.value = false;
      var fetched = await _apiService.fetchOnlineTopics();
      apiTopics.assignAll(fetched);
    } catch (e) {
      isError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void importSelectedFromApi(List<Topic> selected) {
    for (var topic in selected) {
      if (!localTopics.any((t) => t.title == topic.title)) {
        localTopics.add(topic);
      }
    }
  }
}