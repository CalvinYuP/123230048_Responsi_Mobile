// lib/controllers/cart_controller.dart

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/product_model.dart';

class CartController {
  static const String _boxName = 'cart_box';

  static Box get _box => Hive.box(_boxName);

  static ValueListenable<Box> get boxListenable =>
      Hive.box(_boxName).listenable();

  static Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  static List<Product> getCartItems() {
    final items = _box.values.toList();
    return items
        .map((item) => Product.fromJson(json.decode(item as String)))
        .toList();
  }

  static bool isInCart(int productId) {
    return _box.containsKey(productId.toString());
  }

  static Future<void> addToCart(Product product) async {
    await _box.put(product.id.toString(), json.encode(product.toJson()));
  }

  static Future<void> removeFromCart(int productId) async {
    await _box.delete(productId.toString());
  }

  static int getCartCount() {
    return _box.length;
  }
}
