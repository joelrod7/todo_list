import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final void Function(String id) onToggle;
  final void Function(String id) onDelete;

  const TaskItem({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        // Checkbox to mark as completed
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) => onToggle(task.id),
        ),
        title: Text(
          task.title,
          style: task.isDone
              ? TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: theme.colorScheme.outline,
                )
              : null,
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Delete task',
          color: theme.colorScheme.error,
          onPressed: () => onDelete(task.id),
        ),
      ),
    );
  }
}