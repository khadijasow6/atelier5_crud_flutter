import 'package:flutter/material.dart';
import '../models/post.dart';
import '../repositories/post_repository.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository repository = PostRepository();

  List<Post> posts = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchPosts() async {
    isLoading = true;
    notifyListeners();

    try {
      posts = await repository.getAll();
      error = null;
    } catch (e) {
      error = "Erreur de chargement";
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> deletePost(int id) async {
    await repository.delete(id);
    posts.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}