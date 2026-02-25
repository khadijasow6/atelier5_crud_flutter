import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../providers/post_provider.dart';

class DetailScreen extends StatelessWidget {
  final Post post;

  const DetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text("Détail")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(post.title, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(post.body),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                await provider.deletePost(post.id!);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Supprimé")));
              },
              child: const Text("Supprimer"),
            )
          ],
        ),
      ),
    );
  }
}