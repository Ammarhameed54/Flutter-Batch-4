import 'dart:convert';

import 'package:http/http.dart' as http;

class PostsStream {
  //

  Stream<List<dynamic>> fetchPosts() async* {
    //

    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

    final response = await http.get(url);

    //
    if (response.statusCode == 200) {
      final posts = jsonDecode(response.body) as List<dynamic>;
      yield posts;
    }else{
      throw Exception("Unable to get Data");
    }

    
  }
}
