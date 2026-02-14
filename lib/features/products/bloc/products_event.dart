part of 'products_bloc.dart';

abstract class ProductsEvent {}

class ProductsInitialFetchEvent extends ProductsEvent {}

class ProductsLoadMoreEvent extends ProductsEvent {}

class ProductsSearchEvent extends ProductsEvent {
  final String query;
  ProductsSearchEvent({required this.query});
}

class ProductsSortEvent extends ProductsEvent {
  final String sortBy;
  ProductsSortEvent({required this.sortBy});
}

class ProductsFilterByCategoryEvent extends ProductsEvent {
  final String? category;
  ProductsFilterByCategoryEvent({this.category});
}

class ProductsRefreshEvent extends ProductsEvent {}

// Search-screen-specific events
class ProductsSearchQueryChanged extends ProductsEvent {
  final String query;
  ProductsSearchQueryChanged({required this.query});
}

class ProductsSearchCleared extends ProductsEvent {}

class ProductsSearchClearRecent extends ProductsEvent {}
