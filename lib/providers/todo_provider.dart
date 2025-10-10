import 'package:flutter/foundation.dart';
import '../models/todo_item.dart';

class TodoProvider extends ChangeNotifier {
  final List<TodoItem> _items = [];

  List<TodoItem> get items => List.unmodifiable(_items);

  void add(String title) {
    _items.add(TodoItem(id: DateTime.now().toIso8601String(), title: title));
    notifyListeners();
  }

  void toggle(String id) {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx == -1) return;
    _items[idx].completed = !_items[idx].completed;
    notifyListeners();
  }

  void remove(String id) {
    _items.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
