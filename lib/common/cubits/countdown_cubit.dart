import 'dart:async';
import 'package:bloc/bloc.dart';

/// Cubit for managing countdown timer state
class CountdownCubit extends Cubit<Duration> {
  Timer? _timer;
  final DateTime endTime;
  final VoidCallback? onTimerEnd;

  CountdownCubit({required this.endTime, this.onTimerEnd})
    : super(Duration.zero) {
    _updateRemainingTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateRemainingTime();
    });
  }

  void _updateRemainingTime() {
    final now = DateTime.now();
    final remaining = endTime.difference(now);

    if (remaining.isNegative) {
      emit(Duration.zero);
      _timer?.cancel();
      onTimerEnd?.call();
    } else {
      emit(remaining);
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

// Needed for VoidCallback
typedef VoidCallback = void Function();
