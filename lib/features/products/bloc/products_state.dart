part of 'products_bloc.dart';

abstract class ProductsState {}

abstract class ProductsActionState extends ProductsState {}

class ProductsInitialState extends ProductsState {}

class ProductsLoadingState extends ProductsState {}

class ProductsLoadedState extends ProductsState {
  final List<ProductModel> products;
  final bool hasMore;
  final bool isLoadingMore;
  final int total;
  final String? currentQuery;
  final String? currentCategory;
  final String currentSort;

  ProductsLoadedState({
    required this.products,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.total = 0,
    this.currentQuery,
    this.currentCategory,
    this.currentSort = '',
  });
}

class ProductsErrorState extends ProductsState {
  final String message;
  ProductsErrorState({required this.message});
}

class ProductsEmptyState extends ProductsState {}

// Search-screen-specific states
class ProductsSearchInitialState extends ProductsState {
  final List<String> recentSearches;
  ProductsSearchInitialState({this.recentSearches = const []});
}

class ProductsSearchLoadingState extends ProductsState {}

class ProductsSearchLoadedState extends ProductsState {
  final List<ProductModel> results;
  final int total;
  final List<String> recentSearches;

  ProductsSearchLoadedState({
    required this.results,
    required this.total,
    this.recentSearches = const [],
  });
}

class ProductsSearchEmptyState extends ProductsState {
  final List<String> recentSearches;
  ProductsSearchEmptyState({this.recentSearches = const []});
}

class ProductsSearchErrorState extends ProductsState {
  final String message;
  final List<String> recentSearches;

  ProductsSearchErrorState({
    required this.message,
    this.recentSearches = const [],
  });
}
