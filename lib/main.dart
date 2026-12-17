import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'GetX/controller/counter_controller.dart';
import 'GetX/view/post_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //

  Get.put(CounterController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      
      title: "Apis Practice Project",
      home: PostView(),
    );
  }
}