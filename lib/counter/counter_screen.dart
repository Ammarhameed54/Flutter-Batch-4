import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_apis/counter/counter_bloc.dart';
import 'package:flutter_application_apis/counter/counter_event.dart';
import 'package:flutter_application_apis/counter/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBlocScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterBloc, CounterState>(
        builder: (context, state) {
          return Center(child: Text(state.count.toString()));
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterBloc>().add(CounterINcrement());
        },
      ),
    );
  }
}
