import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/posts_stream.dart';

class PostsStreamsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    PostsStream postsStream = PostsStream();
    return Scaffold(
      body: StreamBuilder(
        stream: postsStream.fetchPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final post = snapshot.data![index];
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
