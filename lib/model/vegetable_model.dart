import 'dart:convert';
import 'package:ecommerce/model/ingridients.dart';
import 'package:get/get.dart';

class VegetableModel {
  VegetableModel({
     this.imagePAth,
     this.vegetableName,
     this.weight,
     this.price,
    this.protein,
     this.quantity,
    RxBool? isFavorite,
  }):isFavorite= isFavorite ?? false.obs;

  final String? imagePAth;
  final String? vegetableName;
  final double? weight;
  final double? price;
  final Ingredients? protein;
  RxInt? quantity;
  RxBool isFavorite;

  Map<String, dynamic> toJson() {
    return {
      'imagePAth': imagePAth,
      'vegetableName': vegetableName,
      'weight': weight,
      'price': price,
      'protein': protein?.toJson(),
      'quantity': quantity?.value,
      'isFavorite': isFavorite.value,
    };
  }

  factory VegetableModel.fromJson(String jsonString) {
    final Map<String, dynamic> map = json.decode(jsonString);
    return VegetableModel.fromMap(map);
  }

  factory VegetableModel.fromMap(Map<String, dynamic> map) {
    return VegetableModel(
      imagePAth: map['imagePAth'],
      vegetableName: map['vegetableName'],
      weight: map['weight'],
      price: map['price'],
      protein: map['protein'] != null ? Ingredients.fromJson(map['protein']) : null,
      quantity: RxInt(map['quantity'] ?? 0),
      isFavorite: map['isFavorite'] != null ? RxBool(map['isFavorite']) : false.obs,
    );
  }
}
