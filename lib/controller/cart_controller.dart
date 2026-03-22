import 'dart:convert';

import 'package:ecommerce/data/user_data.dart';
import 'package:ecommerce/model/vegetable_model.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartController extends GetxController {
  final RxList<VegetableModel> vegetableList = <VegetableModel>[].obs;
  final RxList<VegetableModel> itemList = userData.obs;
  late SharedPreferences preferences;
  RxDouble totalPrice = 0.0.obs;
  RxBool isLiked = false.obs;
  final RxList<VegetableModel> purchasedOrder = <VegetableModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadInstance();
  }

  double totalPriceItem() {
    totalPrice = 0.0.obs;
    if (vegetableList.isNotEmpty) {
      for (final vegetable in vegetableList) {
        totalPrice.value +=
            (vegetable.quantity?.value ?? 0) * (vegetable.price ?? 0);
      }
      return totalPrice.value;
    }
    return 0;
  }

  // Initialize SharedPreferences
  loadInstance() async {
    // print("SharedPreferences instantiated");
    preferences = await SharedPreferences.getInstance();
    loadCart();
  }

  // Add or update the vegetable in the cart
  loadCart() async {
    final prefs = preferences.getStringList('vegetable');

    if (prefs != null && prefs.isNotEmpty) {
      // Ensure prefs is not empty
      // Deserialize the cart data
      vegetableList.value = prefs.map((itemJson) {
        return VegetableModel.fromJson(itemJson);
      }).toList();
      // Now check if vegetableList is not empty before accessing it
      if (vegetableList.isNotEmpty) {
        for (int i = 0; i < vegetableList.length; i++) {
          VegetableModel vegetable = vegetableList[i];
          final index = itemList.indexWhere(
              (item) => item.vegetableName == vegetable.vegetableName);
          if (index != -1) {
            itemList[index].quantity = vegetable.quantity;
          }
        }
      }
    }
  }

  //add the item or quantity
  addCart(VegetableModel vegetable) async {
    final idx = itemList
        .indexWhere((item) => item.vegetableName == vegetable.vegetableName);

    final index = vegetableList
        .indexWhere((item) => item.vegetableName == vegetable.vegetableName);

    if (index != -1) {
      //  updating the quantity
      vegetableList[index].quantity?.value++;
      itemList[idx].quantity = vegetableList[index].quantity;
    } else {
      vegetable.quantity?.value++;
      itemList[idx].quantity = vegetable.quantity;
      vegetableList.add(vegetable);
    }
    await saveCart();
  }

  //remove the quantity or remove from the cart
  void removeCart(VegetableModel vegetable) async {
    // Ensure idx is valid
    final idx = itemList
        .indexWhere((item) => item.vegetableName == vegetable.vegetableName);
    final index = vegetableList
        .indexWhere((item) => item.vegetableName == vegetable.vegetableName);

    if (index != -1) {
      if ((vegetable.quantity?.value)! > 0) {
        vegetableList[index].quantity?.value--;
        itemList[idx].quantity = vegetableList[index].quantity;
        if (vegetableList[index].quantity?.value == 0) {
          vegetableList.removeAt(index);
        }
        await saveCart();
      } else {
        return;
      }
    }
  }

  saveCart() async {
    // Converting vegetable list to JSON
    List<String> vegetableJsonList =
        vegetableList.map((item) => jsonEncode(item.toJson())).toList();
    await preferences.setStringList('vegetable', vegetableJsonList);
    // print("value==>${preferences.getStringList('vegetable')}");
  }

  void onFavouriteTap(VegetableModel vegetableModel) {
    vegetableModel.isFavorite.value = !vegetableModel.isFavorite.value;
    final idx = itemList.indexWhere(
        (item) => item.vegetableName == vegetableModel.vegetableName);
    itemList[idx].isFavorite.value = vegetableModel.isFavorite.value;
    final index = vegetableList.indexWhere(
        (item) => item.vegetableName == vegetableModel.vegetableName);
    if (index != -1) {
      vegetableList[index].isFavorite.value = vegetableModel.isFavorite.value;
      saveCart();
    } else {
      return;
    }
  }

  onPurchased() async {
    if (vegetableList.isEmpty) {
      return;
    } else {
      for (final item in vegetableList) {
        purchasedOrder.add(item);
      }
      await purchased();
      for (final item in vegetableList) {
        item.quantity?.value = 0;
      }
      vegetableList.clear();
      purchasedOrder.clear();
      await saveCart();
      await loadOrder();
    }
  }

  purchased() async {
    List<String> vegetableJsonList =
        purchasedOrder.map((item) => jsonEncode(item.toJson())).toList();
    await preferences.setStringList('purchased', vegetableJsonList);
    // print("value==>${preferences.getStringList('purchased')}");
  }

  loadOrder() async {
    final prefs = preferences.getStringList('purchased');
    if (prefs != null) {
      purchasedOrder.value = prefs.map((itemJson) {
        return VegetableModel.fromJson(itemJson);
      }).toList();
    }
  }

  double getValue() {
    double value = totalPriceItem() <= 40 ? totalPriceItem() / 40 : 1;
    return value.clamp(0.0, 1.0);
  }
}
