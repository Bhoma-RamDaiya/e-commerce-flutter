import 'package:flutter/material.dart';
import 'package:get/get.dart';


  void showSnak(){
    Get.snackbar(
      "Thank you for shopping with us!!",
      "Your order has been successfully placed!!",
      // titleText:  Text("here are the title"), // for styling and any purpose use it
      // messageText: Text("Display the message here"),// it will override the previous text
      colorText: Colors.white,
      backgroundColor: Colors.greenAccent,
      borderRadius: 30,
      dismissDirection: DismissDirection.horizontal,
      isDismissible: false,
      showProgressIndicator: true,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.symmetric(vertical: 12 , horizontal: 10),
      padding: const EdgeInsets.symmetric(vertical: 12 , horizontal: 10),
    );
  }


