import 'package:bloc/bloc.dart';

/// Cubit for managing carousel/page view index
class CarouselCubit extends Cubit<int> {
  CarouselCubit() : super(0);

  void changePage(int index) => emit(index);
}
