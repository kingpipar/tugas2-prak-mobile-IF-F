import 'package:belajar_getx/bindings/cart_binding.dart';
import 'package:belajar_getx/bindings/product_binding.dart';
import 'package:belajar_getx/views/pages/cart_page.dart';
import 'package:belajar_getx/views/pages/product_detail_page.dart';
import 'package:belajar_getx/views/pages/product_page.dart';
import 'package:get/get.dart';

class Routes {
  static const product = '/product';
  static const detail = '/detail';
  static const cart = '/cart';
}

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.product,
      page: () => const ProductPage(),
      binding: BindingsBuilder(() {
        ProductBinding().dependencies();
        CartBinding().dependencies();
      }),
    ),
    GetPage(
      name: Routes.detail,
      page: () => ProductDetailPage(),
      binding: CartBinding(),
    ),
    GetPage(
      name: Routes.cart,
      page: () => const CartPage(),
      binding: CartBinding(),
    ),
  ];
}