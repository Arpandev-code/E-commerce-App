part of 'cart_bloc.dart';

abstract class CartEvent {}

class CartInitialFetchEvent extends CartEvent {}

class CartAddEvent extends CartEvent {
  final ProductModel product;
  CartAddEvent({required this.product});
}

class CartRemoveEvent extends CartEvent {
  final int productId;
  CartRemoveEvent({required this.productId});
}

class CartToggleSelectionEvent extends CartEvent {
  final int productId;
  CartToggleSelectionEvent({required this.productId});
}

class CartToggleSelectAllEvent extends CartEvent {}

class CartRemoveSelectedEvent extends CartEvent {}

class CartUpdateQuantityEvent extends CartEvent {
  final int productId;
  final int quantity;
  CartUpdateQuantityEvent({required this.productId, required this.quantity});
}

class CartClearEvent extends CartEvent {}
