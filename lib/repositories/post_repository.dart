import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';
import '../services/api_client.dart';

class PostRepository {
  final ApiClient apiClient = ApiClient();

  Future<List<Post>> getAll() async {
    final prefs = await SharedPreferences.getInstance();

    try {
      final response = await apiClient.dio.get('/posts');
      prefs.setString('cached_posts', jsonEncode(response.data));

      return (response.data as List)
          .map((json) => Post.fromJson(json))
          .toList();
    } catch (e) {
      final cached = prefs.getString('cached_posts');
      if (cached != null) {
        final List decoded = jsonDecode(cached);
        return decoded.map((e) => Post.fromJson(e)).toList();
      }
      rethrow;
    }
  }

  Future<Post> getById(int id) async {
    final response = await apiClient.dio.get('/posts/$id');
    return Post.fromJson(response.data);
  }

  Future<void> create(Post post) async {
    await apiClient.dio.post('/posts', data: post.toJson());
  }

  Future<void> update(int id, Post post) async {
    await apiClient.dio.put('/posts/$id', data: post.toJson());
  }

  Future<void> delete(int id) async {
    await apiClient.dio.delete('/posts/$id');
  }
}