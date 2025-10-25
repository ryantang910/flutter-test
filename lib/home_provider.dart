import 'package:flutter/material.dart';
import 'package:flutter_application_1/post_provider.dart';
// import 'package:flutter_application_1/api_service.dart';
import 'package:provider/provider.dart';

class PostWithProviderPage extends StatefulWidget {
  const PostWithProviderPage({super.key});

  @override
  State<PostWithProviderPage> createState() => _PostPageState();
}

class _PostPageState extends State<PostWithProviderPage> {
  late Future<List<dynamic>> postsFuture;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<PostProvider>(context, listen: false).fetchPosts());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(onPressed: provider.fetchPosts, icon: const Icon(Icons.refresh))
        ],
      ),
      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text("Error: ${provider.errorMessage}"));
          } else if (provider.posts.isEmpty) {
            return const Center(child: Text("No posts found"));
          } else {
            return RefreshIndicator(
              onRefresh: provider.fetchPosts,
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final post = provider.posts[index];
                  return ListTile(
                    title: Text(post['title']),
                    subtitle: Text(post['body']),
                  );
                },
                itemCount: provider.posts.length,
              )
            );
          }
        }),
    );
  }
}