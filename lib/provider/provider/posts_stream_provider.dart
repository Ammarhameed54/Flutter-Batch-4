import 'dart:async';

import 'package:flutter_application_apis/posts_stream.dart';
import 'package:flutter_application_apis/provider/view/post_stream_provider_page.dart';
import 'package:material_ui/material_ui.dart';

class PostsStreamProvider extends ChangeNotifier {
  //

  PostsStream postsStream = PostsStream();

  //
  bool _isLoading = false;
  String? _errorrmessage = '';
  List<dynamic> _posts = [];
  StreamSubscription<List<dynamic>>? streamSubscription;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorrmessage;
  List<dynamic> get posts => _posts;

  //

  PostStreamProviderPage(){
    fetchPosts();
  }


  void fetchPosts(){

    streamSubscription!.cancel();
    _isLoading = true;
    _errorrmessage = null;
    notifyListeners();


    //

    streamSubscription = postsStream.fetchPosts().listen(
      (event) {
        _posts = event;
        _isLoading = false;
        _errorrmessage = null;
        notifyListeners();
      },

      onError: (e) {
        _errorrmessage = "${e.toString()}";
        _isLoading = false;
        notifyListeners();
      },
    );

  }
}
