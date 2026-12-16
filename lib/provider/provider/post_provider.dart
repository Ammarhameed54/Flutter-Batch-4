import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class PostProvider extends ChangeNotifier {
  //
  bool _isLoading = false;
  String? _errorrmessage = '';
  List<dynamic> _posts = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorrmessage;
  List<dynamic> get posts => _posts;

  //

  Future<void> getPosts() async {
    //

    _isLoading = true;
    _errorrmessage = null;
    notifyListeners();

    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

      final response = await http.get(url);

      //

      if (response.statusCode == 200) {
        _posts = jsonDecode(response.body) as List<dynamic>;
      } else {
        _errorrmessage = "Unable to Fetch";
      }
    } catch (e) {
      _errorrmessage = "Unable to Fetch";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
