import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/post_controller.dart';

class PostView extends StatefulWidget {
  const new({super.key});

  @override
  State<PostView> createState() => _PostViewState();

}

class _PostViewState extends State<PostView> {

  final postController = Get.put(PostController());

  final titleController = TextEditingController();
  final bodyController = TextEditingController();


  @override
  void dispose() {
    // TODO: implement dispose
    
    titleController.dispose();
    bodyController.dispose();
    super.dispose();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,

        title: Text("Create Post"),


      ),



      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),


            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text("New Post",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,

                ),),

                SizedBox(
                  height: 12,
                ),

                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: "Title",
                    hintText: " Enter post title",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                  ),
                ),

                 SizedBox(
                  height: 12,
                ),

                TextField(
                  controller: bodyController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Body",
                    hintText: " Enter post body",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    )
                  ),
                ),

                SizedBox(height: 14,),

                Obx(() {
                  if (postController.isCreating.value) {
                    return Center(child: CircularProgressIndicator(),);


                    
                  }


                  return SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),

                        )
                      ),
                      onPressed:() {
                        if (titleController.text.isEmpty || bodyController.text.isEmpty) {
                          Get.snackbar(
                            "Empty" , 
                            "Write title and body",
                           
                           );
                           return;

                        }
                        postController.createPost(
                          titleController.text,
                          bodyController.text,


                          );

                          titleController.clear();
                          bodyController.clear();

                      
                    }, child: Text("Create Post")),

                  );
                },),

                
                    Obx(() {
                  if (postController.successMessage.value != null) {
                    return Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 6),
                          Text(
                            postController.successMessage.value!,
                            style: TextStyle(color: Colors.green),
                          ),
                        ],
                      ),
                    );
                  }

                  return SizedBox();
                }),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              if (postController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (postController.errorMessage.value != null) {
                return Center(
                  child: Text("${postController.errorMessage.value}"),
                );
              }

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: postController.posts.length,
                itemBuilder: (context, index) {
                  final post = postController.posts[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          child: Text("${post['id']}"),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post['title'].toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(post['body'].toString()),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
                },)

       ) ],
            ),
          );
      
    
  }
}