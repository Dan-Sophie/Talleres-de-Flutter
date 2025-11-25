import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo_model.dart';

class TodoInput extends StatefulWidget {
  const TodoInput({super.key});

  @override
  State<TodoInput> createState() => _TodoInputState();
}

class _TodoInputState extends State<TodoInput> {
  final TextEditingController controlador = TextEditingController();

  @override
  void dispose() {
    controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controlador,
          decoration: const InputDecoration(
            hintText: "Escribe una tarea",
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            final texto = controlador.text.trim();

            if (texto.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("La tarea no puede estar vacía")),
              );
              return;
            }

            context.read<TodoModel>().agregarTarea(texto);
            controlador.clear();
            FocusScope.of(context).unfocus();
          },
          child: const Text("Agregar Tarea"),
        ),
      ],
    );
  }
}
