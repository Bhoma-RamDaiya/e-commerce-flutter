import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/widget/dashboard_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashBoardScreen extends StatelessWidget {
  DashBoardScreen({super.key});
  final CartController controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    double screenWidth= MediaQuery.sizeOf(context).width;

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(150),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.filter_alt),
                    SizedBox(width: 10,),
                    Icon(Icons.search_outlined),
                  ],
                ),
              ),
              SizedBox(height: 10,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Vegetable",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 27,
                      color: Color.fromRGBO(8, 8, 8, 1)),
                ),
              ),
              SizedBox(height: 20,),
              TabBar(isScrollable: true, tabs: [
                Text(
                  "All",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(32, 32, 32, 1),
                  ),
                ),
                Text(
                  "spicy",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(32, 32, 32, 1),
                  ),
                ),
                Text(
                  "Dressing",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(32, 32, 32, 1),
                  ),
                ),
                Text(
                  "sweets",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(32, 32, 32, 1),
                  ),
                ),
                Text(
                  "Root",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color.fromRGBO(32, 32, 32, 1),
                  ),
                ),
              ])

            ]),

        ),
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        body: TabBarView(children: [
          DashBoardWidget(),
          DashBoardWidget(),
          const Center(
            child: Text("Sorry Unavailable product try later"),
          ),
          const Center(
            child: Text("Sorry Unavailable product try later"),
          ),
          const Center(
            child: Text("Sorry Unavailable product try later"),
          ),
        ]),
        floatingActionButton: InkWell(
          onTap: () {
            Get.to(()=>CartScreen());

          },
          child: Container(
            width:screenWidth>1270 ? screenWidth*.5 :screenWidth,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(25)),
              color: Colors.black,
            ),
            child: Row(
              children: [
                const Text(
                  'To Cart',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
                const SizedBox(
                  width: 10,
                ),
                Obx(() => SizedBox(
                      width: 160,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final item in controller.vegetableList)
                              Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: Colors.white),
                                  child: Image.asset(
                                    item.imagePAth??"",
                                    height: 30,
                                    width: 30,
                                  ))
                          ],
                        ),
                      ),
                    )),
                const Spacer(),
                Obx(() => controller.totalPriceItem() > 0
                    ? Text(
                        "\$ ${controller.totalPriceItem().toStringAsFixed(2)}",
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      )
                    : const Text("")),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }
}
