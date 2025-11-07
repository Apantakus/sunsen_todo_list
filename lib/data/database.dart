import 'package:hive/hive.dart';

class ToDoDatabase {
  List toDoList = [];


  //reference the box

  final _mybox = Hive.box('my-todo-list-box');

  //run this method if it's the first ever time opening this app.
  void createInitialData() {
    toDoList = [
      ["Make Tutorial", false],
      ["Do Exercise", false],
      ["Read a Book", false],
      ["Watch a Movie", false],
      ["Listen to a podcast", false],
    ];
  }

  //load the data from the database if not first time

  void loadFromDatabase (){
    toDoList = _mybox.get("TODOLIST");
  }


  //Update the database
  void updateDatabase () {
    _mybox.put("TODOLIST", toDoList);
  }

}