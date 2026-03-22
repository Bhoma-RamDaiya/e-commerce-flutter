import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/screens/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchasedScreen extends StatelessWidget {
  PurchasedScreen({super.key});
  final CartController controller = Get.find<CartController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your purchased order"),
      ),
      body: controller.purchasedOrder.isNotEmpty?showOrders():noOrders()
      ,
      floatingActionButton: ElevatedButton(onPressed: (){
        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => DashBoardScreen(), maintainState: true), (Route<dynamic> route) => false,);
      }, style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
      )
      ), child: const Text("Buy More", style: TextStyle(
          fontSize: 20,
       color: Colors.white,
          fontWeight: FontWeight.w600),)),
    );
  }
  Widget showOrders(){
    return ListView.builder(
        itemCount: controller.purchasedOrder.length,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Image.asset(
                    controller.purchasedOrder[index].imagePAth??"",
                    height: 50,
                    width: 50,
                  ),
                  Text(
                    controller.purchasedOrder[index].vegetableName??"",
                    style: const TextStyle(
                        fontSize: 25,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                  )
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total price : \$ ${(controller.purchasedOrder[index]
                        .price??0)*(controller.purchasedOrder[index].quantity?.value??0)}",
                    style: const TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "per item: ${controller.purchasedOrder[index].weight} kg",
                    style: const TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                  ),
                  Text(
                    " Quantity : ${controller.purchasedOrder[index].quantity?.value??0}",
                    style: const TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        fontWeight: FontWeight.w600),
                  )
                ],
              )
            ],
          ),
        )
    );
  }
  Widget noOrders(){
    return const Padding(
      padding: EdgeInsets.all(8.0),
      child: Center(
        child: Text(
          "You haven't purchased any products recently.\nBrowse our store to discover new items!",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }


}
