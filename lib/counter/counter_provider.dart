import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/counter/counter_bloc.dart';
import 'package:flutter_application_apis/counter/counter_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBlocProvider extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: CounterBlocScreen(),
    );
  }
}
