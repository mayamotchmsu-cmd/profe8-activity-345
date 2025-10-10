import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_item.dart';

const _kTodoKey = 'todo_items_json';

class TodoProvider extends ChangeNotifier {
  final List<TodoItem> _items = [];

  TodoProvider() {
    _load();
  }

  List<TodoItem> get items => List.unmodifiable(_items);

  void add(String title) {
    _items.add(TodoItem(id: DateTime.now().toIso8601String(), title: title));
    _save();
    notifyListeners();
  }

  void toggle(String id) {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _items[idx].completed = !_items[idx].completed;
    _save();
    notifyListeners();
  }

  void remove(String id) {
    _items.removeWhere((t) => t.id == id);
    _save();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = _items.map((t) => {'id': t.id, 'title': t.title, 'completed': t.completed}).toList();
    await prefs.setString(_kTodoKey, jsonEncode(jsonList));
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_kTodoKey)) return;
    final raw = prefs.getString(_kTodoKey);
    if (raw == null) return;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      _items.clear();
      for (final e in decoded) {
        _items.add(TodoItem(id: e['id'] as String, title: e['title'] as String, completed: e['completed'] as bool));
      }
      notifyListeners();
    } catch (_) {
      // ignore parse errors
    }
  }
}
