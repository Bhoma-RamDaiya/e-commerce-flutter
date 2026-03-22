import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/screens/purchased_screen.dart';
import 'package:ecommerce/widget/cart_widget.dart';
import 'package:ecommerce/widget/snak_bars.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final CartController controller = Get.find<CartController>();

  double screenWidth = Get.width;

  @override
  Widget build(BuildContext context) {
    // return the main screen
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Cart",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 27),
        ),
      ),
      body: Obx(
        () => controller.vegetableList.value.isNotEmpty
            ? Column(
                children: [
                  loaderWidget(controller.vegetableList.length),
                  Expanded(
                    child: ListView.builder(
                        padding: const EdgeInsets.only(bottom: 80),
                        itemCount: controller.vegetableList.isNotEmpty
                            ? controller.vegetableList.length
                            : 0,
                        itemBuilder: (ctx, index) {
                          return CartWidget(
                            vegetable: controller.vegetableList[index],
                            addMoreItem: () {
                              controller
                                  .addCart(controller.vegetableList[index]);
                            },
                            removeItemQuantity: () {
                              controller
                                  .removeCart(controller.vegetableList[index]);
                            },
                          );
                        }),
                  ),
                ],
              )
            : const Center(
                child: Text(
                  "Your cart is empty. Start shopping now!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
      ),
      floatingActionButton: InkWell(
        onTap: () async {
          if (controller.vegetableList.isNotEmpty) {
            showSnak();
          }
          await controller.onPurchased();
          Get.to(() => PurchasedScreen());
          // Navigator.of(context).push(MaterialPageRoute(
          //   builder: (context) => PurchasedScreen(),
          //   maintainState: true,
          // ) );
        },
        child: Container(
          width: screenWidth > 1270 ? screenWidth * .5 : screenWidth,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            color: Colors.black,
          ),
          child: Row(
            children: [
              const Text(
                'Check Out',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              const Spacer(),
              Obx(() => controller.totalPriceItem() > 0
                  ? Text(
                      "\$ ${controller.totalPriceItem().toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.white, fontSize: 20),
                    )
                  : const Text("")),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget loaderWidget(int item) {
    if (item > 0) {
      return Row(
        children: [
          const SizedBox(
            width: 20,
          ),
          SvgPicture.asset(
            "assets/images/car_right.svg",
            height: 40,
            width: 40,
            // colorFilter: const ColorFilter.mode(Color(0xff3e3e3e), BlendMode.color),
            semanticsLabel: 'car',
          ),
          const SizedBox(
            width: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(controller.totalPriceItem() <= 40
                      ? "Before free shipping "
                      : 'Your shipping is free'),
                  Text(
                    controller.totalPriceItem() <= 40
                        ? "\$ ${(40 - controller.totalPriceItem()).toStringAsFixed(2)}"
                        : '',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              SizedBox(
                  width: screenWidth < 790
                      ? screenWidth * 0.7
                      : screenWidth < 1270
                          ? screenWidth * .8
                          : screenWidth * .85,
                  child: LinearProgressIndicator(
                    value: controller.getValue(),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Color(0xff74d8bb)),
                  )),
            ],
          ),
          const SizedBox(
            width: 12,
          ),
        ],
      );
    } else {
      return Container();
    }
  }
}
