import 'package:flutter/cupertino.dart';
import 'package:flutter_application_apis/GetX/controller/counter_controller.dart';
import 'package:flutter_application_apis/GetX/view/screen2.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/route_manager.dart';
import 'package:material_ui/material_ui.dart';

class CounterView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //
    final controller = Get.find<CounterController>();
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //
            // Text(controller.count.toString()),

            Obx(() {
              return Text(controller.count.toString());
            }),

            //
            ElevatedButton(
              onPressed: () {
                Get.to(Screen2());
              },
              child: Text("Navigate to Screen 2"),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
