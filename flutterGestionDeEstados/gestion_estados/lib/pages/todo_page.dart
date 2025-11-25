import 'package:flutter/material.dart';
import '../widgets/todo_input.dart';
import '../widgets/todo_list.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mini App To-Do")),
      body: const Padding(
        padding: EdgeInsets.all(12.0),
        child: Column(
          children: [
            TodoInput(),
            SizedBox(height: 10),
            Expanded(child: TodoList()),
          ],
        ),
      ),
    );
  }
}

