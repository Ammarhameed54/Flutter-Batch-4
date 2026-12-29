// import 'dart:async';

// import 'package:flutter_application_apis/posts_stream.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class PostStreamRiverpodNotifier extends StreamNotifier<List<dynamic>> {
//   @override
//   Stream<List<dynamic>> build() {
//     return
//   }

//   //

//   PostsStream postsStream = PostsStream();

//   StreamSubscription<List<dynamic>>? streamSubscription;

//   void fetchPosts(){
//     streamSubscription = postsStream.fetchPosts().listen((event) {
//       state = event;
//     },)
//   }
// }

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

final postsRiverpodStreamProvider = StreamProvider.autoDispose<List<dynamic>>((
  ref,
) async* {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

  final response = await http.get(url);

  //
  if (response.statusCode == 200) {
    final posts = jsonDecode(response.body) as List<dynamic>;
    yield posts;
  } else {
    throw Exception("Unable to get Data");
  }
});
