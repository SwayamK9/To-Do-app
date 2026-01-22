import 'package:flutter/material.dart';
import 'package:my_app/util/dialogue_box.dart';
import 'package:my_app/util/todoTile.dart';

class ToDo extends StatefulWidget {
  const ToDo({super.key});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  TextEditingController _controller = TextEditingController();
  //Dummy List
  List toDoList = [
    ["Make Anda", false],
    ["Learn Flutter", false],
  ];

  // onchanged function
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      toDoList[index][1] = !toDoList[index][1];
    });
  }

  //save new task
  void saveNewTask() {
    setState(() {
      toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  //create New Task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogueBox(
          controller: _controller,
          onSaved: saveNewTask,
          onCanceled: Navigator.of(context).pop,
        );
      },
    );
  }

  //delete task
  void _deleteTask(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen[200],
      appBar: AppBar(
        title: Center(child: Text("TO DO")),
        backgroundColor: Colors.lightGreen[200],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.lightGreen[300],
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: toDoList[index][0],
            taskCompleted: toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            onPressed: (context) => _deleteTask(index),
          );
        },
      ),
    );
  }
}
