import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/service/photo_service.dart';

class PhotosView extends StatefulWidget {
  const new({super.key});

  @override
  State<PhotosView> createState() => _PhotosViewState();
}

class _PhotosViewState extends State<PhotosView> {
  //

  PhotoService photoService = PhotoService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Unsplash APi"),
      //   centerTitle: true,
      //   backgroundColor: Colors.green,
      // ),
      body: FutureBuilder(
        future: photoService.fetchPhotos(),
        builder: (context, snapshot) {

          print(snapshot.data);

          //
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Colors.green,
              ),
            );
          }

          final data = snapshot.data!;
          return GridView.builder(
            itemCount: data.length,
            
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {

              //
              final photoData = data[index];
              final photoDescription = photoData.description;
              final photoOwner = photoData.name;
              final image = photoData.image;
              print(image);
              return Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  image: DecorationImage(image: NetworkImage(image))
                ),

                child: Column(
                  children: [
                    //

                    Text(photoOwner),
                    Text(photoDescription),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
