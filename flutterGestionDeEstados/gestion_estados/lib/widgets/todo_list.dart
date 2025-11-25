import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo_model.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TodoModel>(
      builder: (_, modelo, __) {
        return ListView.builder(
          itemCount: modelo.tareas.length,
          itemBuilder: (context, index) {
            final tarea = modelo.tareas[index];

            return Dismissible(
              key: ValueKey(tarea.texto + index.toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) => modelo.eliminarTarea(index),
              child: ListTile(
                leading: Checkbox(
                  value: tarea.completada,
                  onChanged: (_) => modelo.toggleCompletada(index),
                ),
                title: Text(
                  tarea.texto,
                  style: TextStyle(
                    decoration:
                        tarea.completada ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
