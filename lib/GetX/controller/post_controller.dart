import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PostController extends GetxController {


  RxBool _isLoading = false.obs;
  RxBool _isCreating = false.obs;
  RxnString _errorMessage = RxnString();
  RxnString _successMessage = RxnString();
  RxList<dynamic> _posts = [].obs;


  //Getters

  RxBool get isLoading => _isLoading;
  RxBool get isCreating => _isCreating;
  RxnString get errorMessage => _errorMessage;
  RxnString get successMessage => _successMessage;
  RxList<dynamic> get posts => _posts;


  @override
  void onInit(){
    super.onInit();
    fetchPosts();


  }


  Future<void> fetchPosts ()async{

    _isLoading.value = true;
    _errorMessage.value = null;


    try {

      final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");
      
      final response = await http.get(url);

      if (response.statusCode == 200) {
        _posts.value = jsonDecode(response.body) as List<dynamic>;


      }else{
        _errorMessage.value = "Unable to get ${response.statusCode}";

      }
      
    } catch (e) {
      _errorMessage.value = "Failed ${e.toString()}";
      
    }finally{
      _isLoading.value = false;


    }
  }




  Future<void>  createPost (String title, String body) async{

   _isCreating.value = true;
   _errorMessage.value = null;
   _successMessage.value = null;

   
    try {
      final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'body': body,
          'userId': 1,
        }),
      );

      //

      if (response.statusCode == 201) {
        final newPost = jsonDecode(response.body);
        _posts.insert(0, newPost);
        _successMessage.value = "Post created successfully";
      } else {
        _errorMessage.value = "Unable to create ${response.statusCode}";
      }
    } catch (e) {
      _errorMessage.value = "Failed ${e.toString()}";
    } finally {
      _isCreating.value = false;
    }



  }}