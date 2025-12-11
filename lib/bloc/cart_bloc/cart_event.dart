
import '../../models/product_model.dart';

abstract class CartEvent {}

class AddQuantity extends CartEvent {
  final ProductModel product;
  AddQuantity(this.product);
}

class RemoveQuantity extends CartEvent {
  final ProductModel product;
  RemoveQuantity(this.product);
}

class DeleteItem extends CartEvent {
  final ProductModel product;
  DeleteItem(this.product);
}

