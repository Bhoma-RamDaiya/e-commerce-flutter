import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/model/vegetable_model.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/show_ingredients_details.dart';

class ProductDetailScreen extends StatelessWidget {
  ProductDetailScreen({super.key, required this.product});
  final VegetableModel product;
  CartController controller = Get.find<CartController>();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      appBar: AppBar(
        backgroundColor: const Color(0xffffffff),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
                top: 10.0, left: 10, right: 10, bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                    alignment: Alignment.center,
                    child: Image.asset(
                      product.imagePAth ?? "",
                      height: 400,
                      fit: BoxFit.fill,
                    )),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  product.vegetableName ?? "veg name",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color.fromRGBO(52, 52, 52, 1),
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),
                const Text(
                  "in 100 grams",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    color: const Color(0xffffffff),
                    border: Border.all(
                      color: const Color(0xfff8f8f8),
                    )
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ShowIngredientsWidget(
                        itemQuantity: '${product.protein?.calorie}',
                        itemName: 'Calorie',
                      ),
                      ShowIngredientsWidget(
                        itemQuantity: '${product.protein?.proteins}',
                        itemName: 'protein',
                      ),
                      ShowIngredientsWidget(
                        itemQuantity: '${product.protein?.fots}',
                        itemName: 'fots',
                      ),
                      ShowIngredientsWidget(
                        itemQuantity: '${product.protein?.carbs}',
                        itemName: 'carbs',
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      width: MediaQuery.sizeOf(context).width * 0.8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: const Color(0xfffaf9f7)
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                              onPressed: () {
                                (product.quantity?.value ?? 0) > 0
                                    ? controller.removeCart(product)
                                    : null;
                              },
                              icon: const Icon(Icons.remove)),
                          Obx(
                            () => Text(
                                "${(product.quantity?.value ?? 0) > 0
                                    ? (product.weight ?? 0) *
                                    (product.quantity?.value ?? 0)
                                    : product.weight} kg",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                )),
                          ),
                          IconButton(
                              onPressed: () {
                                controller.addCart(product);
                              },
                              icon: const Icon(Icons.add))
                        ],
                      ),
                    ),
                    Container(
                        padding: const EdgeInsets.all(4),
                        width: MediaQuery.sizeOf(context).width * 0.12,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(19),
                            color: const Color(0xfffaf9f7)
                        ),
                        child: Obx(
                          () => IconButton(
                            onPressed: () {
                              // Toggle the isFavorite state
                              controller.onFavouriteTap(product);
                            },
                            icon: Icon(
                              product.isFavorite.value
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                          ),
                        ))
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: InkWell(
        onTap: () {
          Get.to(()=> CartScreen(),transition: Transition.topLevel);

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
                'Check out cart',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20),
              ),
              const Spacer(),
              Obx(
                () => Text(
                  'price: \$ ${(product.quantity?.value ?? 0) >= 1
                      ? ((product.price ?? 0)
                      * (product.quantity?.value ?? 0)).toStringAsFixed(2)
                      : (product.price ?? 0).toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
