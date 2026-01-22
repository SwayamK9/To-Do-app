import 'package:flutter/material.dart';
import 'package:my_app/util/my_buttons.dart';

class DialogueBox extends StatelessWidget {
  final controller;
  final VoidCallback onSaved;
  final VoidCallback onCanceled;
  const DialogueBox({
    super.key,
    required this.controller,
    required this.onSaved,
    required this.onCanceled,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.lightGreen[200],
      content: Container(
        height: 240,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Missions to be Accomplished : "),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hint: Text("Type here"),
                border: OutlineInputBorder(),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyButtons(text: "Save", onPressed: onSaved),
                MyButtons(text: "Cancel", onPressed: onCanceled),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
