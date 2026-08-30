
class Task {
  final String id;
  final String title;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.isDone = false,
  });

  /// Devuelve una copia de esta tarea con los campos indicados modificados.
  Task copyWith({
    String? title,
    bool? isDone,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }

  @override
  String toString() => 'Task(id: $id, title: $title, isDone: $isDone)';
}