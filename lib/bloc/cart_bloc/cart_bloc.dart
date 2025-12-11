import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product_model.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState(items: {})) {
    on<AddQuantity>(_increment);
    on<RemoveQuantity>(_decrement);
    on<DeleteItem>(_deleteItem);
  }
  void _deleteItem(DeleteItem event, Emitter<CartState> emit) {
    final items = Map<ProductModel, int>.from(state.items);

    if (items.containsKey(event.product)) {
      items.remove(event.product); // direct delete
    }

    emit(state.copyWith(items: items));
  }



  void _increment(AddQuantity event, Emitter<CartState> emit) {
    final items = Map<ProductModel, int>.from(state.items);

    if (!items.containsKey(event.product)) {
      items[event.product] = 1;
    } else {
      items[event.product] = items[event.product]! + 1;
    }

    emit(state.copyWith(items: items));
  }

  void _decrement(RemoveQuantity event, Emitter<CartState> emit) {
    final items = Map<ProductModel, int>.from(state.items);

    if (!items.containsKey(event.product)) return;

    if (items[event.product] == 1) {
      items.remove(event.product);
    } else {
      items[event.product] = items[event.product]! - 1;
    }

    emit(state.copyWith(items: items));
  }
}
