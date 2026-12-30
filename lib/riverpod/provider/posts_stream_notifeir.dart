import 'package:flutter_application_apis/posts_stream.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostsNotifier extends StreamNotifier<List<dynamic>> {

  PostsStream postsStream = PostsStream();
  @override
  Stream<List<dynamic>> build() {
    return postsStream.fetchPosts();
  }
}




final postStreamProvider = StreamNotifierProvider.autoDispose<PostsNotifier,List<dynamic> >(
      PostsNotifier.new);