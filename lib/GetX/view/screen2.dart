import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';

class Screen2 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    void myDialog() {
      Get.dialog(
        Container(
          color: Colors.green,
          child: Column(
            children: [
              //
              Text("Get Dialog"),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Screen2"),

            //
            ElevatedButton(
              onPressed: () {
                Get.snackbar(
                  "Success",
                  "Logged in Successfully",
                  backgroundColor: Colors.green,
                );
              },
              child: Text("Show Snackbar"),
            ),

            //
            ElevatedButton(
              onPressed: () {
                myDialog();
              },
              child: Text("Show Dialog"),
            ),
          ],
        ),
      ),
    );
  }
}
