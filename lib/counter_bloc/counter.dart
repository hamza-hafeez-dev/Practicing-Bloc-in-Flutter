import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_bloc.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_event.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_state.dart';
import 'package:material_ui/material_ui.dart';

class Counter extends StatelessWidget {
  const Counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Text('${state.count}');
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<CounterBloc>().add(Increment(1));
              },
              child: Text('Increment'),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<CounterBloc>().add(Decrement(1));
              },
              child: Text('Decrement'),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                context.read<CounterBloc>().add(Reset(00));
              },
              child: Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}
