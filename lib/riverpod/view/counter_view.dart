import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/riverpod/provider/counter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class CounterViewRiverpod extends ConsumerWidget {
  const CounterViewRiverpod({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, child) {
          final count = ref.watch(counterProviderRiverpod);
          return Center(child: Text("$count"));
        },
      ),

      floatingActionButton: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //

            FloatingActionButton(
              onPressed: () {
                ref.read(counterProviderRiverpod.notifier).increment();
              },
              child: Icon(Icons.add),
            ),

            FloatingActionButton(
              onPressed: () {
                ref.read(counterProviderRiverpod.notifier).decrement();
              },
              child: Icon(Icons.cancel),
            ),
          ],
        ),
      ),
    );
  }
}
