import 'package:flutter_bloc/flutter_bloc.dart';

class Seb7aState {
  final int count;
  final int zekrIndex;

  Seb7aState({
    required this.count,
    required this.zekrIndex,
  });
}

class Seb7aCubit extends Cubit<Seb7aState> {
  Seb7aCubit() : super(Seb7aState(count: 0, zekrIndex: 0));

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
  ];

  void increment() {
    int newCount = state.count + 1;
    int newIndex = state.zekrIndex;

    if (newCount == 33) {
      newCount = 0;
      newIndex = (state.zekrIndex + 1) % azkar.length;
    }

    emit(Seb7aState(count: newCount, zekrIndex: newIndex));
  }

  void reset() {
    emit(Seb7aState(count: 0, zekrIndex: 0));
  }
}