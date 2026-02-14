part of 'cart_bloc.dart';

abstract class CartState {}

abstract class CartActionState extends CartState {}

class CartInitial extends CartState {}

class CartFetchingLoadingState extends CartState {}

class CartFetchingErrorState extends CartState {}

class CartFetchingSuccessfulState extends CartState {
  final List<CartModel> items;
  final double totalAmount;
  final int totalItems;

  CartFetchingSuccessfulState({
    required this.items,
    required this.totalAmount,
    required this.totalItems,
  });
}

class CartAdditionSuccessState extends CartActionState {}

class CartAdditionErrorState extends CartActionState {}

class CartItemRemovedState extends CartActionState {}

class CartClearedState extends CartActionState {}
