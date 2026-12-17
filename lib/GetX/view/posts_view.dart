import 'package:material_ui/material_ui.dart';
import 'package:flutter_application_apis/GetX/controller/posts_controller.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:http/http.dart';

class PostsView extends StatefulWidget {
  const new({super.key});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  final controller = Get.put(PostsController());
  final postController = Get.find<PostsController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      postController.fetchPosts();
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.red,
      //   title: Text("Apis with Getx"),
      // ),
      body: Obx(() {
        if (postController.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (postController.errorMessage.value != null) {
          return Center(child: Text("${postController.errorMessage.value}"));
        }

        return ListView.builder(
          itemCount: postController.posts.length,

          itemBuilder: (context, index) {
            final post = postController.posts.value[index];
            final title = post['title'];
            final body = post['body'];

            return Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                tileColor: Colors.white,
                title: Text(title.toString()),
                subtitle: Text(body.toString()),
              ),
            );
          },
        );
      }),
    );
  }
}
