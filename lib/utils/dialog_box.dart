import 'package:flutter/material.dart';
import 'package:sunsen_todo_app/utils/my_button.dart';

class DialogBox extends StatelessWidget {
  final controller;
  VoidCallback onSave;
  VoidCallback onCancel;
  DialogBox({super.key,
    required this.controller,
    required this.onCancel,
    required this.onSave});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.green[300],
      content: Container(
        height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //get user input
            TextField(
              controller: controller,
              style: TextStyle(color: Colors.white, fontSize: 30),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Add a new task',
              ),
            ),
            SizedBox(height: 50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                MyButton(text: 'Save',
                    onPressed: onSave
                ),
                MyButton(text: 'Cancel',
                    onPressed: onCancel),
              ],
            ),

            //save and cancel buttons
          ],
        ),
      ),

    );
  }
}
