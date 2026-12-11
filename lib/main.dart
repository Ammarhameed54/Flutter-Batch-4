import 'package:flutter/cupertino.dart';
import 'package:flutter_application_apis/views/photos_view.dart';
import 'package:material_ui/material_ui.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();

runApp(MyApp());
}



class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Apis Practice Project
      title: "Apis Practice Project",
      home: PhotosView(),
    );
  }
}