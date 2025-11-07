import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:sunsen_todo_app/pages/todo_page.dart';

void main() async {

  //Initializing Hive
  await Hive.initFlutter();

  //open a box
  var box = await Hive.openBox('my-todo-list-box');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sunsen TO-DO APP',
      theme: ThemeData(
        primarySwatch: Colors.green,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: HomePage(

      ),
    );
  }
}


