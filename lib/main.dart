import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practices/counter_bloc/counter.dart';
import 'package:flutter_bloc_practices/counter_bloc/home_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: MaterialApp(
        home: Counter(),
        debugShowCheckedModeBanner: false,
        title: 'Try To Do Some Bloc',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
