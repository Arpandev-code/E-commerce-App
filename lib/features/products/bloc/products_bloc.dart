import 'package:bloc/bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/errors/error_handler.dart';
import '../../../core/errors/exceptions.dart';
import '../data/models/product_model.dart';
import '../data/repositories/products_repository.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final ProductsRepository _repository;
  List<ProductModel> _allProducts = [];
  int _currentSkip = 0;
  final int _limit = AppConstants.defaultPageSize;
  bool _hasMore = true;
  String? _currentQuery;
  String? _currentCategory;

  // Search screen state
  List<String> _recentSearches = [
    'iPhone 15 Pro',
    'AirPods',
    'Samsung Galaxy',
    'Nintendo Switch',
  ];

  ProductsBloc({ProductsRepository? repository})
    : _repository = repository ?? ProductsRepository(),
      super(ProductsInitialState()) {
    on<ProductsInitialFetchEvent>(_onInitialFetch);
    on<ProductsLoadMoreEvent>(_onLoadMore);
    on<ProductsSearchEvent>(_onSearch);
    on<ProductsSortEvent>(_onSort);
    on<ProductsFilterByCategoryEvent>(_onFilterByCategory);
    on<ProductsRefreshEvent>(_onRefresh);
    // Search screen handlers
    on<ProductsSearchQueryChanged>(_onSearchQueryChanged);
    on<ProductsSearchCleared>(_onSearchCleared);
    on<ProductsSearchClearRecent>(_onSearchClearRecent);
  }

  Future<void> _onInitialFetch(
    ProductsInitialFetchEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoadingState());
    try {
      _currentSkip = 0;
      _currentQuery = null;
      _currentCategory = null;
      final response = await _repository.getProducts(skip: 0, limit: _limit);
      _allProducts = response.products;
      _hasMore = response.hasMore;
      _currentSkip = _limit;

      if (_allProducts.isEmpty) {
        emit(ProductsEmptyState());
      } else {
        emit(
          ProductsLoadedState(
            products: List.from(_allProducts),
            hasMore: _hasMore,
            total: response.total,
          ),
        );
      }
    } on AppException catch (e) {
      emit(ProductsErrorState(message: ErrorHandler.getMessage(e)));
    } catch (e) {
      emit(ProductsErrorState(message: e.toString()));
    }
  }

  Future<void> _onLoadMore(
    ProductsLoadMoreEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (!_hasMore) return;
    if (state is! ProductsLoadedState) return;
    final currentState = state as ProductsLoadedState;
    if (currentState.isLoadingMore) return;

    emit(
      ProductsLoadedState(
        products: List.from(_allProducts),
        hasMore: _hasMore,
        isLoadingMore: true,
        total: currentState.total,
        currentQuery: _currentQuery,
        currentCategory: _currentCategory,
      ),
    );

    try {
      late final response;
      if (_currentQuery != null && _currentQuery!.isNotEmpty) {
        response = await _repository.searchProducts(
          query: _currentQuery!,
          skip: _currentSkip,
          limit: _limit,
        );
      } else if (_currentCategory != null) {
        response = await _repository.getProductsByCategory(
          category: _currentCategory!,
          skip: _currentSkip,
          limit: _limit,
        );
      } else {
        response = await _repository.getProducts(
          skip: _currentSkip,
          limit: _limit,
        );
      }

      _allProducts.addAll(response.products);
      _hasMore = response.hasMore;
      _currentSkip += _limit;

      emit(
        ProductsLoadedState(
          products: List.from(_allProducts),
          hasMore: _hasMore,
          total: response.total,
          currentQuery: _currentQuery,
          currentCategory: _currentCategory,
        ),
      );
    } catch (e) {
      emit(
        ProductsLoadedState(
          products: List.from(_allProducts),
          hasMore: _hasMore,
          total: currentState.total,
          currentQuery: _currentQuery,
          currentCategory: _currentCategory,
        ),
      );
    }
  }

  Future<void> _onSearch(
    ProductsSearchEvent event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductsLoadingState());
    try {
      _currentQuery = event.query;
      _currentCategory = null;
      _currentSkip = 0;
      final response = await _repository.searchProducts(
        query: event.query,
        skip: 0,
        limit: _limit,
      );
      _allProducts = response.products;
      _hasMore = response.hasMore;
      _currentSkip = _limit;

      if (_allProducts.isEmpty) {
        emit(ProductsEmptyState());
      } else {
        emit(
          ProductsLoadedState(
            products: List.from(_allProducts),
            hasMore: _hasMore,
            total: response.total,
            currentQuery: _currentQuery,
          ),
        );
      }
    } on AppException catch (e) {
      emit(ProductsErrorState(message: ErrorHandler.getMessage(e)));
    } catch (e) {
      emit(ProductsErrorState(message: e.toString()));
    }
  }

  void _onSort(ProductsSortEvent event, Emitter<ProductsState> emit) {
    if (_allProducts.isEmpty) return;

    final sorted = List<ProductModel>.from(_allProducts);
    switch (event.sortBy) {
      case 'price_asc':
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_desc':
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'rating':
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'discount':
        sorted.sort(
          (a, b) => b.discountPercentage.compareTo(a.discountPercentage),
        );
        break;
      default:
        break;
    }

    _allProducts = sorted;
    final currentTotal = state is ProductsLoadedState
        ? (state as ProductsLoadedState).total
        : 0;

    emit(
      ProductsLoadedState(
        products: List.from(_allProducts),
        hasMore: _hasMore,
        total: currentTotal,
        currentQuery: _currentQuery,
        currentCategory: _currentCategory,
        currentSort: event.sortBy,
      ),
    );
  }

  Future<void> _onFilterByCategory(
    ProductsFilterByCategoryEvent event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.category == null) {
      add(ProductsInitialFetchEvent());
      return;
    }

    emit(ProductsLoadingState());
    try {
      _currentCategory = event.category;
      _currentQuery = null;
      _currentSkip = 0;
      final response = await _repository.getProductsByCategory(
        category: event.category!,
        skip: 0,
        limit: _limit,
      );
      _allProducts = response.products;
      _hasMore = response.hasMore;
      _currentSkip = _limit;

      if (_allProducts.isEmpty) {
        emit(ProductsEmptyState());
      } else {
        emit(
          ProductsLoadedState(
            products: List.from(_allProducts),
            hasMore: _hasMore,
            total: response.total,
            currentCategory: _currentCategory,
          ),
        );
      }
    } on AppException catch (e) {
      emit(ProductsErrorState(message: ErrorHandler.getMessage(e)));
    } catch (e) {
      emit(ProductsErrorState(message: e.toString()));
    }
  }

  Future<void> _onRefresh(
    ProductsRefreshEvent event,
    Emitter<ProductsState> emit,
  ) async {
    add(ProductsInitialFetchEvent());
  }

  // ───────── Search screen handlers ─────────

  Future<void> _onSearchQueryChanged(
    ProductsSearchQueryChanged event,
    Emitter<ProductsState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      emit(
        ProductsSearchInitialState(recentSearches: List.from(_recentSearches)),
      );
      return;
    }

    if (event.query.length <= 2) return;

    emit(ProductsSearchLoadingState());

    try {
      final response = await _repository.searchProducts(
        query: event.query,
        limit: _limit,
      );

      // Add to recent searches
      if (!_recentSearches.contains(event.query)) {
        _recentSearches.insert(0, event.query);
        if (_recentSearches.length > AppConstants.maxRecentSearches) {
          _recentSearches = _recentSearches.sublist(
            0,
            AppConstants.maxRecentSearches,
          );
        }
      }

      if (response.products.isEmpty) {
        emit(
          ProductsSearchEmptyState(recentSearches: List.from(_recentSearches)),
        );
      } else {
        emit(
          ProductsSearchLoadedState(
            results: response.products,
            total: response.total,
            recentSearches: List.from(_recentSearches),
          ),
        );
      }
    } on AppException catch (e) {
      emit(
        ProductsSearchErrorState(
          message: ErrorHandler.getMessage(e),
          recentSearches: List.from(_recentSearches),
        ),
      );
    } catch (e) {
      emit(
        ProductsSearchErrorState(
          message: e.toString(),
          recentSearches: List.from(_recentSearches),
        ),
      );
    }
  }

  void _onSearchCleared(
    ProductsSearchCleared event,
    Emitter<ProductsState> emit,
  ) {
    emit(
      ProductsSearchInitialState(recentSearches: List.from(_recentSearches)),
    );
  }

  void _onSearchClearRecent(
    ProductsSearchClearRecent event,
    Emitter<ProductsState> emit,
  ) {
    _recentSearches.clear();
    emit(ProductsSearchInitialState(recentSearches: []));
  }
}
