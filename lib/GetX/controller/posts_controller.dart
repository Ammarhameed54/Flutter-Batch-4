import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class PostsController extends GetxController {
  //
  RxBool _isLoading = false.obs;
  RxnString _errorMessage = RxnString();
  RxList<dynamic> _posts = [].obs;

  // Getters

  RxBool get isLoading => _isLoading;
  RxnString get errorMessage => _errorMessage;
  RxList<dynamic> get posts => _posts;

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

    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

      final response = await http.get(url);

      //

      if (response.statusCode == 200) {
        _posts.value = jsonDecode(response.body) as List<dynamic>;
      } else {
        _errorMessage.value =  "Unable to get ${response.statusCode}";
      }
    } catch (e) {
      _errorMessage.value = "Failed ${e.toString()}";
    } finally {
      _isLoading.value = false ;
    }
  }
}
