import 'package:flutter_bloc/flutter_bloc.dart';
import '../../products/data/repositories/products_repository.dart';

part 'categories_state_event.dart';

class CategoriesBloc extends Bloc<CategoriesEvent, CategoriesState> {
  final ProductsRepository _repository;

  CategoriesBloc({ProductsRepository? repository})
    : _repository = repository ?? ProductsRepository(),
      super(CategoriesInitial()) {
    on<FetchCategoriesEvent>(_onFetchCategories);
  }

  Future<void> _onFetchCategories(
    FetchCategoriesEvent event,
    Emitter<CategoriesState> emit,
  ) async {
    emit(CategoriesLoading());
    try {
      final categories = await _repository.getCategories();
      emit(CategoriesLoaded(categories));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }
}
