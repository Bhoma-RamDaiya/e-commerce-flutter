import 'package:ecommerce/model/vegetable_model.dart';
import 'package:ecommerce/screens/cart_screen.dart';
import 'package:ecommerce/screens/dashboard_screen.dart';
import 'package:ecommerce/screens/product_detail_screen.dart';
import 'package:ecommerce/screens/purchased_screen.dart';
import 'package:get/get.dart';

 var route = [
   GetPage(name: '/cart', page: () => CartScreen(),),
   GetPage(name: '/', page: () => DashBoardScreen(),),
  GetPage(name: "/details", page: () => ProductDetailScreen(product: VegetableModel())),
    GetPage(name: "/purchased", page: () => PurchasedScreen(),),
];

