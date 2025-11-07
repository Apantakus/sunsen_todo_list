import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:sunsen_todo_app/data/database.dart';
import 'package:sunsen_todo_app/utils/dialog_box.dart';

import '../utils/todo_tile.dart';
import '../widgets/design_widgets.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //reference the box

  final _mybox = Hive.box('my-todo-list-box');

  //initializing the database
  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
   // If this is the first time of ever opening the app,then create default data
    if(_mybox.get("TODOLIST")== null) {
      db.createInitialData();
    }else{
      //They already have existing data
      db.loadFromDatabase();
    }
  }


  //text_controller to get the input
  final TextEditingController _myController = TextEditingController();



  //what should happen when checkbox is tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDatabase();
  }

  //create a new task

  void createNewTask() {
    showDialog(context: context,
        builder: (context) {
      return DialogBox(
        controller: _myController,
        onSave: saveNewTask,
        onCancel: () => Navigator.of(context).pop(),
      );
        });
  }


  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[300],
      appBar: MyAppBar(title: "My TODO List"),
      floatingActionButton: FloatingActionButton(
         backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          elevation: 5,
          heroTag: 'fab1',
          onPressed: createNewTask,
      child: Icon(Icons.add, size: 28,),),
      body: ListView.builder(
          itemCount: db.toDoList.length,
          itemBuilder: (context, index) {
            return ToDoTile(taskName: db.toDoList[index][0],
                taskCompleted: db.toDoList[index][1],
                onChanged: (value) => checkBoxChanged(value, index),
                deleteFunction:(context) => deleteTask(index),
            );

          }
      )
    );

  }

  void saveNewTask() {
    final text = _myController.text.trim();

    // Close the dialog first if the text is empty
    if (text.isEmpty) {
      _myController.clear();
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      db.toDoList.add([text, false]);
    });

    _myController.clear();
    Navigator.of(context).pop();
  }
}
