import 'package:ecommerce/controller/cart_controller.dart';

import 'package:ecommerce/screens/product_detail_screen.dart';
import 'package:ecommerce/widget/add_remove_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashBoardWidget extends StatelessWidget {
  DashBoardWidget({super.key});
  final CartController controller = Get.put(CartController());
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.sizeOf(context).width;
    int crossAxisCount = screenWidth < 750
        ? 2
        : screenWidth < 1280
            ? 4
            : 6;
    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 90),
      itemCount: controller.itemList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: screenWidth < 700
            ? 0.75
            : screenWidth < 1280
                ? 0.75
                : 0.85,
        crossAxisSpacing: 0,
      ),
      itemBuilder: (BuildContext context, int index) {
        return InkWell(
          onTap: () {
            Get.to(
                ()=>   ProductDetailScreen(product:controller.itemList[index] ),
              transition:Transition.fade,
              duration: const Duration(microseconds: 1),
            );

            // Navigator.of(context).push(MaterialPageRoute(
            //     builder: (ctx) =>
            //         ProductDetailScreen(product: controller.itemList[index])));
          },
          child: Container(
            margin: const EdgeInsets.all(7),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              color: Color.fromRGBO(250, 249, 247, 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                    controller.itemList[index].imagePAth??"",
                    height: 100,
                  ),
                ),
                const Spacer(),
                Obx(
                  () => Text(
                    "\$ ${(controller.itemList[index].quantity?.value??0) > 1 ?
                    ((controller.itemList[index].quantity?.value??1 )*( controller.itemList[index].price??0)).toStringAsFixed(2) :
                    controller.itemList[index].price}",
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                        color: Colors.black),
                  ),
                ),
                Text(
                  controller.itemList[index].vegetableName??"",
                  style: const TextStyle(
                      fontWeight: FontWeight.w300,
                      fontSize: 16,
                      color: Colors.black),
                ),
                Obx(
                  () => AddRemoveWidget(
                    weight: controller.itemList[index].weight??1,
                    isGreaterThen: controller.itemList[index].quantity?.value??0,
                    addItem: () {
                      controller.addCart(controller.itemList[index]);
                    },
                    removeItem: () {
                      controller.removeCart(controller.itemList[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
