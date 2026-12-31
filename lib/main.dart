import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_application_apis/GetX/controller/counter_controller.dart';
import 'package:flutter_application_apis/GetX/controller/posts_controller.dart';
import 'package:flutter_application_apis/GetX/view/counter_view.dart';
import 'package:flutter_application_apis/GetX/view/posts_view.dart';
import 'package:flutter_application_apis/counter/counter_provider.dart';
import 'package:flutter_application_apis/posts_streams_screen.dart';
import 'package:flutter_application_apis/provider/provider/post_provider.dart';
import 'package:flutter_application_apis/provider/provider/posts_stream_provider.dart';
import 'package:flutter_application_apis/provider/view/posts_page.dart';
import 'package:flutter_application_apis/riverpod/view/counter_view.dart';
import 'package:flutter_application_apis/riverpod/view/post_stream_with_stream_notifier.dart';
import 'package:flutter_application_apis/riverpod/view/posts_stream_page.dart';
import 'package:flutter_application_apis/riverpod/view/rivepod_posts_view.dart';
import 'package:flutter_application_apis/views/photos_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //

  // Get.put(CounterController());
  // Get.put(PostsController());

  runApp(ProviderScope(child: MyApp()));

  // runApp(
  //   MultiProvider(
  //     providers: [
  //       // ChangeNotifierProvider(
  //       //   create: (context) => PostProvider(),
  //       // ),
  //       ChangeNotifierProvider(create: (context) =>PostsStreamProvider() ,)
  //     ],
  //     child: MyApp(),
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // return GetMaterialApp(
    //   debugShowCheckedModeBanner: false,

    //   // Apis Practice Project
    //   title: "Apis Practice Project",
    //   home: CounterView(),
    // );
    // return GetMaterialApp(debugShowCheckedModeBanner: false, home: PostsView());

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterBlocProvider(),
    );
  }
}
