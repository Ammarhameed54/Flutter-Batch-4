import 'dart:convert';

import 'package:flutter_application_apis/model/photo.dart';
import 'package:http/http.dart' as http;

class PhotoService {
  String baseUrl = "https://api.unsplash.com/photos?/per_page=50";
  String accessKey = "unsplash_key";

  //

  Future<List<Photo>> fetchPhotos() async {
    //

    final url = Uri.parse(baseUrl);

    final response = await http.get(
      url,
      headers: {'Authorization': 'Client-ID $accessKey'},
    );

    //

    try {
      if (response.statusCode == 200) {
        final List<dynamic> rawData = jsonDecode(response.body);

        //

        return rawData.map((e) => Photo.fromMap(e)).toList();
      }
    } catch (e) {
      throw Exception("Data no found");
    }
    throw Exception("Not found");
  }
}
