import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled19/screens/home_screen.dart';
import 'cubits/todo_cubit.dart';

void main() async {

  runApp(BlocProvider(create: (context) => TodoCubit(), child: MyApp(),));
}

class MyApp extends StatelessWidget {

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
