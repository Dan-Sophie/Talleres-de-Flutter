import 'package:flutter/material.dart';
import 'tarea.dart';

class TodoModel extends ChangeNotifier {
  final List<Tarea> _tareas = [];

  List<Tarea> get tareas => List.unmodifiable(_tareas);

  void agregarTarea(String texto) {
    _tareas.add(Tarea(texto));
    notifyListeners();
  }

  void eliminarTarea(int index) {
    _tareas.removeAt(index);
    notifyListeners();
  }

  void toggleCompletada(int index) {
    _tareas[index].completada = !_tareas[index].completada;
    notifyListeners();
  }
}

