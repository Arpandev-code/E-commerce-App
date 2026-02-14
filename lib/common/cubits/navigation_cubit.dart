import 'package:bloc/bloc.dart';

/// Cubit for managing bottom navigation index
class NavigationCubit extends Cubit<int> {
  NavigationCubit() : super(0);

  void changeTab(int index) => emit(index);
}
