import 'package:bloc/bloc.dart';
import '../models/cart_model.dart';
import '../../products/data/models/product_model.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final List<CartModel> _cartItems = [];

  CartBloc() : super(CartInitial()) {
    on<CartInitialFetchEvent>(_onInitialFetch);
    on<CartAddEvent>(_onAddToCart);
    on<CartRemoveEvent>(_onRemoveFromCart);
    on<CartToggleSelectionEvent>(_onToggleSelection);
    on<CartToggleSelectAllEvent>(_onToggleSelectAll);
    on<CartRemoveSelectedEvent>(_onRemoveSelectedFromCart);
    on<CartUpdateQuantityEvent>(_onUpdateQuantity);
    on<CartClearEvent>(_onClearCart);
  }

  void _onInitialFetch(CartInitialFetchEvent event, Emitter<CartState> emit) {
    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: _calculateTotal(),
        totalItems: _cartItems.length,
      ),
    );
  }

  void _onAddToCart(CartAddEvent event, Emitter<CartState> emit) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.id == event.product.id,
    );

    if (existingIndex >= 0) {
      final existing = _cartItems[existingIndex];
      _cartItems[existingIndex] = CartModel(
        id: existing.id,
        title: existing.title,
        description: existing.description,
        price: existing.price,
        category: existing.category,
        image: existing.image,
        rating: existing.rating,
        quantity: existing.quantity + 1,
      );
    } else {
      _cartItems.add(
        CartModel(
          id: event.product.id,
          title: event.product.title,
          description: event.product.description,
          price: event.product.discountedPrice,
          category: event.product.category,
          image: event.product.thumbnail,
          rating: event.product.rating,
          quantity: 1,
        ),
      );
    }

    emit(CartAdditionSuccessState());
    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: _calculateTotal(),
        totalItems: _cartItems.length,
      ),
    );
  }

  void _onRemoveFromCart(CartRemoveEvent event, Emitter<CartState> emit) {
    _cartItems.removeWhere((item) => item.id == event.productId);
    emit(CartItemRemovedState());
    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: _calculateTotal(),
        totalItems: _cartItems.length,
      ),
    );
  }

  void _onToggleSelection(
    CartToggleSelectionEvent event,
    Emitter<CartState> emit,
  ) {
    var index = _cartItems.indexWhere((item) => item.id == event.productId);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(
        isSelected: !_cartItems[index].isSelected,
      );
      _emitSuccessState(emit);
    }
  }

  void _onToggleSelectAll(
    CartToggleSelectAllEvent event,
    Emitter<CartState> emit,
  ) {
    final allSelected = _cartItems.every((item) => item.isSelected);
    for (int i = 0; i < _cartItems.length; i++) {
      _cartItems[i] = _cartItems[i].copyWith(isSelected: !allSelected);
    }
    _emitSuccessState(emit);
  }

  void _onRemoveSelectedFromCart(
    CartRemoveSelectedEvent event,
    Emitter<CartState> emit,
  ) {
    _cartItems.removeWhere((item) => item.isSelected);
    emit(CartItemRemovedState());
    _emitSuccessState(emit);
  }

  void _emitSuccessState(Emitter<CartState> emit) {
    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: _calculateTotal(),
        totalItems: _cartItems.length,
      ),
    );
  }

  void _onUpdateQuantity(
    CartUpdateQuantityEvent event,
    Emitter<CartState> emit,
  ) {
    final index = _cartItems.indexWhere((item) => item.id == event.productId);
    if (index < 0) return;

    if (event.quantity <= 0) {
      _cartItems.removeAt(index);
    } else {
      final existing = _cartItems[index];
      _cartItems[index] = CartModel(
        id: existing.id,
        title: existing.title,
        description: existing.description,
        price: existing.price,
        category: existing.category,
        image: existing.image,
        rating: existing.rating,
        quantity: event.quantity,
      );
    }

    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: _calculateTotal(),
        totalItems: _cartItems.length,
      ),
    );
  }

  void _onClearCart(CartClearEvent event, Emitter<CartState> emit) {
    _cartItems.clear();
    emit(CartClearedState());
    emit(
      CartFetchingSuccessfulState(
        items: List.from(_cartItems),
        totalAmount: 0,
        totalItems: 0,
      ),
    );
  }

  double _calculateTotal() {
    return _cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );
  }
}
