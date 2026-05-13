import 'package:belajar_getx/models/product.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final RxList<Product> cartItems = <Product>[].obs;

  void addProduct(Product product) {
    cartItems.add(product);
  }

  void removeProduct(Product product) {
    cartItems.remove(product);
  }

  double get totalPrice {
    return cartItems.fold(0.0, (total, product) => total + product.price);
  }
}