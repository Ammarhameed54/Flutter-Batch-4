import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/service/posts_service.dart';

class PostsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    PostsService postsService = PostsService();
    return Scaffold(
      // appBar: AppBar(title: Text("APis All Methods")),
      body: FutureBuilder(
        future: postsService.getPosts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          //

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final post = data[index];
              final title = post.title;
              final body = post.body;
              final id = post.id;
              return ListTile(
                title: Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Text(body, style: TextStyle(color: Colors.grey)),
                trailing: IconButton(
                  onPressed: () async {
                    postsService.deletePost(id: id);
                  },
                  icon: Icon(Icons.delete),
                ),

                leading: IconButton(onPressed: () async{
                  postsService.createPost(
                    
                  );
                  
                }, icon: Icon(Icons.create)),
              );
            },
          );
        },
      ),
    );
  }
}
