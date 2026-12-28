import 'dart:async';
import 'dart:convert';

import 'package:flutter_application_apis/posts_stream.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class PostsStreamController extends GetxController {
  //
  RxBool _isLoading = false.obs;
  RxnString _errorMessage = RxnString();
  RxList<dynamic> _posts = [].obs;

  // Getters

  RxBool get isLoading => _isLoading;
  RxnString get errorMessage => _errorMessage;
  RxList<dynamic> get posts => _posts;

  PostsStream postsStream = PostsStream();
  StreamSubscription<List<dynamic>>? streamSubscription;

  //

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    _isLoading.value = true;
    _errorMessage.value = null;
    //


streamSubscription = postsStream.fetchPosts().listen(
      (event) {
        _posts = event.obs;
        _isLoading = false.obs;
        _errorMessage = RxnString();
  
      },

      onError: (e) {
        _errorMessage = RxnString("${e.toString()}");
        _isLoading = false.obs;

      },
    );


  }
}
