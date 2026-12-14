import 'package:flutter/cupertino.dart';
import 'package:flutter_application_apis/GetX/controller/counter_controller.dart';
import 'package:flutter_application_apis/GetX/view/counter_view.dart';
import 'package:flutter_application_apis/views/photos_view.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/utils.dart';
import 'package:material_ui/material_ui.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //

  Get.put(CounterController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // Apis Practice Project
      title: "Apis Practice Project",
      home: CounterView(),
    );
  }
}
