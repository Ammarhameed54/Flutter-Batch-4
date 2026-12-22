import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterNotifier extends Notifier<int> {
  @override
  build() {
    return 0;
  }

  void increment() {
    state = state + 1;
  }

  // Decrement

  void decrement() {
    state = state - 1;
  }
}

final counterProviderRiverpod = NotifierProvider.autoDispose<CounterNotifier, int>(
  CounterNotifier.new,
);



// Dont Use this one 
final helloProvider = Provider<int>((ref) {
  return 0;
});