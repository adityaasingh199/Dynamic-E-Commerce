
import '../../models/product_model.dart';

class CartState {
  final Map<ProductModel, int> items;

  CartState({required this.items});

  double get totalPrice {
    double total = 0;
    items.forEach((product, qty) {
      total += product.price * qty;
    });
    return total;
  }

  CartState copyWith({Map<ProductModel, int>? items}) {
    return CartState(items: items ?? this.items);
  }
}
