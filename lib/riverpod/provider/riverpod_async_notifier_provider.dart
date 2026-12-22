import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class PostsNotifier extends AsyncNotifier<List<dynamic>> {
  @override
  Future<List<dynamic>> build() async {
    return _fetchPosts();
  }

  // Fetch Posts

  Future<List<dynamic>> _fetchPosts() async {
    final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }

    throw Exception("Unable to Fetch");
  }
}

final postsProvider =
    AsyncNotifierProvider.autoDispose<PostsNotifier, List<dynamic>>(
      PostsNotifier.new,
    );


    // Dont use this one 

final postFutureProvider = FutureProvider.autoDispose<List<dynamic>>((
  ref,
) async {
  final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body) as List<dynamic>;
  }
  throw Exception("Unable to fetch Data");
});
