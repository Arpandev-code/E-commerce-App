import 'package:bloc/bloc.dart';

/// State for product detail UI
class ProductDetailState {
  final int currentImageIndex;
  final bool isDescExpanded;

  const ProductDetailState({
    this.currentImageIndex = 0,
    this.isDescExpanded = false,
  });

  ProductDetailState copyWith({int? currentImageIndex, bool? isDescExpanded}) {
    return ProductDetailState(
      currentImageIndex: currentImageIndex ?? this.currentImageIndex,
      isDescExpanded: isDescExpanded ?? this.isDescExpanded,
    );
  }
}

/// Cubit for managing product detail screen UI state
class ProductDetailCubit extends Cubit<ProductDetailState> {
  ProductDetailCubit() : super(const ProductDetailState());

  void changeImage(int index) {
    emit(state.copyWith(currentImageIndex: index));
  }

  void toggleDescription() {
    emit(state.copyWith(isDescExpanded: !state.isDescExpanded));
  }
}
