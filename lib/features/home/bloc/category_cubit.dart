import 'package:bloc/bloc.dart';

/// Cubit for managing selected category index
class CategoryCubit extends Cubit<int> {
  CategoryCubit() : super(-1);

  void selectCategory(int index) => emit(index);
}
