import 'package:api_task_using_bloc/presentation/home_screen.dart';
import 'package:api_task_using_bloc/utils/bloc_provider.dart';
import 'package:flutter/material.dart';

import 'bloc/api_bloc.dart';
import 'data/services/api_service.dart';

void main() {
  final apiBloc = ApiBloc(ApiService());
  runApp(BlocProvider(
    bloc: apiBloc,
      child: const MyApp()));
}

class MyApp extends StatelessWidget {


  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home:HomeScreen()
    );
  }
}
