import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/model/vegetable_model.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CartWidget extends StatelessWidget {
  CartController controller = Get.put(CartController());
  CartWidget(
      {super.key,
      required this.vegetable,
      required this.addMoreItem,
      required this.removeItemQuantity});
  final void Function() addMoreItem;
  final void Function() removeItemQuantity;
  final VegetableModel vegetable;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          color: Color.fromRGBO(250, 249, 247, 1)),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Image.asset(
            vegetable.imagePAth ?? "",
            height: 60,
            width: 60,
          ),
          const SizedBox(
            width: 40,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vegetable.vegetableName ?? "",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                      onPressed: removeItemQuantity,
                      icon: const Icon(Icons.remove)),
                  const SizedBox(
                    width: 25,
                  ),
                  Obx(
                    () => Text(
                        "${(vegetable.weight ?? 1) * (vegetable.quantity?.value ?? 1)} kg",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        )),
                  ),
                  const SizedBox(
                    width: 25,
                  ),
                  IconButton(
                      onPressed: addMoreItem, icon: const Icon(Icons.add)),
                  const SizedBox(
                    width: 30,
                  ),
                  Obx(
                    () => Text(
                        (vegetable.quantity?.value ?? 1) <= 1
                            ? "\$${vegetable.price}"
                            : "\$${((vegetable.price ?? 0) *
                            (vegetable.quantity?.value ?? 0)).toStringAsFixed(2)}",
                        style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color.fromRGBO(225, 224, 222, 1))),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

}
