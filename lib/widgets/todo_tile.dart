import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';

class TodoTile extends StatelessWidget {

  final Todo todo;

  const TodoTile({
    super.key,
    required this.todo,
  });

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<TodoProvider>(
      context,
      listen: false,
    );

    return Card(
      color: todo.color.withValues(alpha: 0.75),

      child: ListTile(

        leading: Checkbox(
          value: todo.isDone,

          onChanged: (_) {
            provider.toggleDone(todo.id);
          },
        ),

        title: Text(
          todo.title,

          style: TextStyle(
            fontWeight: FontWeight.bold,

            decoration: todo.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),

        subtitle: Text(todo.description),

        trailing: IconButton(
          onPressed: () {
            provider.removeTodo(todo.id);
          },

          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}