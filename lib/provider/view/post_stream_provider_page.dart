import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/provider/provider/posts_stream_provider.dart';

import 'package:provider/provider.dart';

class PostStreamProviderPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PostStreamProviderPage> createState() => _PostStreamProviderPageState();
}

class _PostStreamProviderPageState extends State<PostStreamProviderPage> {
  @override
  Widget build(BuildContext context) {
    PostsStreamProvider streamProvider = PostsStreamProvider();
    return Scaffold(
      body: Consumer<PostsStreamProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          final posts = provider.posts;
          return ListView.builder(
            itemBuilder: (context, index) {
              final post = posts[index];
              return ListTile(
                title: Text(post['title']),
                subtitle: Text(post['body']),
              );
            },
          );
        },
      ),
    );
  }
}
