import 'dart:async';
import 'package:ecommerce/screens/dashboard_screen.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../gen/assets.gen.dart';
class SplashScreen extends StatefulWidget{
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(const Duration(seconds: 3),() {
      Get.to(()=>DashBoardScreen());
    } ,);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Assets.images.carrot.image(width: 40, height: 40,color: Colors.yellow),
          const Text("ECommerce" ,style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 40,
          ),
          textAlign: TextAlign.center,),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 30),

          child: const CircularProgressIndicator(
            valueColor:AlwaysStoppedAnimation(Colors.greenAccent),

          )),

      ],
        )

    )

    );
  }
}
