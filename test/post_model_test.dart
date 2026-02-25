import 'package:flutter_test/flutter_test.dart';
import 'package:atelier5_crud_flutter/models/post.dart';

void main() {
  test('Post fromJson', () {
    final post = Post.fromJson({
      'id': 1,
      'title': 'Test',
      'body': 'Body'
    });

    expect(post.title, 'Test');
  });
}