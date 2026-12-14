import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class CounterController extends GetxController{
  

  // 

   RxInt count = 0.obs;


   // increment

   void increment(){
    count++;
   }


   // Decrement

   void decrement(){
    count--;
   }


}