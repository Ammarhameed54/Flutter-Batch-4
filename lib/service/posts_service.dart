import 'dart:convert';

import 'package:flutter_application_apis/model/posts.dart';
import 'package:http/http.dart' as http;

class PostsService {
  //

  final String baseUrl = "https://jsonplaceholder.typicode.com";

  //

  final Map<String, String> header = {
   'Content-Type': 'application/json; charset=UTF-8',
  };

  //

  Future<List<PostsModel>> getPosts() async {
   final url = Uri.parse('$baseUrl/posts');

    final response = await http.get(url);
    if (response.statusCode == 200) {
     List<dynamic> rawData = jsonDecode(response.body);

     return rawData.map((e) => PostsModel.fromMap(e),).toList();
    } else {
      throw Exception("Error");
    }
  }

  Future<PostsModel> createPost({
    String? title,
    String? body,
  }) async {
    //

    final url = Uri.parse('$baseUrl/posts');

    final response = await http.post(
      headers: header,

      url,
      body: jsonEncode({'userId': 1, 'title': title, 'body': body}),
    );

    //

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return PostsModel.fromMap(data);
    } else {
      throw Exception("Error ");
    }
  }

  //

  Future<PostsModel> updatePost({
    int? id,
    String? title,
    String? body,
  }) async {
    //

    final url = Uri.parse('$baseUrl/posts/$id');

    final response = await http.put(
      headers: header,
      url,
      body: jsonEncode({'userId': 1, 'id': id, 'title': title, 'body': body}),
    );

    //

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return PostsModel.fromMap(data);
    } else {
      throw Exception("Error");
    }
  }

  //

  Future<PostsModel> patchPosts({int? id, String? title}) async {
    //

   final url = Uri.parse('$baseUrl/posts/$id');

    final response = await http.patch(
      url,

      headers: header,
      body: jsonEncode({'title': title}),
    );

    //

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return PostsModel.fromMap(data);
    } else {
      throw Exception("Error Patching");
    }
  }

  //

  Future<void> deletePost({int? id}) async {
    final url = Uri.parse('$baseUrl/posts/$id');
    final response = await http.delete(url);

    if (response.statusCode == 200) {
      print("Data Deleted Successfully");
    } else {
      throw Exception("Error");
    }

   
  }
}
