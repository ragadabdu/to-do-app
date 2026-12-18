import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart';

class TodoNotifier extends StateNotifier<List<Todo>> {
  TodoNotifier() : super([]) {
    _load();
  }

  static const _storageKey = 'todos';

  // ---------- Persistence (optional) ----------
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;
    final list = jsonDecode(raw) as List;
    state = list
        .map((e) => Todo.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(state.map((t) => t.toJson()).toList()),
    );
  }

  // ---------- Operations ----------
  void addTodo(String title, String description) {
    final newTodo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    state = [newTodo, ...state]; // NEW ITEMS AT TOP
    _save();
  }

  void toggleComplete(String id) {
    state = state
        .map((t) => t.id == id ? t.copyWith(isCompleted: !t.isCompleted) : t)
        .toList();
    _save();
  }

  void editTodo(String id, String title, String description) {
    state = state
        .map((t) => t.id == id
            ? t.copyWith(title: title, description: description)
            : t)
        .toList();
    _save();
  }

  void deleteTodo(String id) {
    state = state.where((t) => t.id != id).toList();
    _save();
  }

  Todo? findById(String id) {
    for (final t in state) {
      if (t.id == id) return t;
    }
    return null;
  }
}

final todoProvider =
    StateNotifierProvider<TodoNotifier, List<Todo>>((ref) => TodoNotifier());