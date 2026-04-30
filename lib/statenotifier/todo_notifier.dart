import 'package:flutter_riverpod/flutter_riverpod.dart';

// StateNotifier
class TodoNotifier extends StateNotifier<List<String>> {
  TodoNotifier() : super([]);

  void addTodo(String task) {
    state = [...state, task]; // add item
  }

  void removeTodo(int index) {
    final newList = [...state];
    newList.removeAt(index);
    state = newList;
  }
}

// Provider
final todoProvider =
    StateNotifierProvider<TodoNotifier, List<String>>((ref) {
  return TodoNotifier();
});