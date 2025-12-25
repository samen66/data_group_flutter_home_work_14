import 'package:flutter/material.dart';
import '../../../domain/models/task.dart';

/// Экран списка задач
class TasksListScreen extends StatefulWidget {
  const TasksListScreen({super.key});

  @override
  State<TasksListScreen> createState() => _TasksListScreenState();
}

class _TasksListScreenState extends State<TasksListScreen> {
  // Список задач вынесен в состояние виджета
  late List<Task> tasks;

  @override
  void initState() {
    super.initState();
    tasks = [
      Task(id: '1', title: 'Задача 1'),
      Task(id: '2', title: 'Задача 2'),
      Task(id: '3', title: 'Задача 3'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список задач'),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: tasks.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final task = tasks[index];
          return ListTile(
            leading: Icon(
              task.isCompleted
                  ? Icons.check_box
                  : Icons.check_box_outline_blank,
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                color: task.isCompleted
                    ? Colors.grey
                    : null,
              ),
            ),
            onTap: () {
              setState(() {
                task.isCompleted = !task.isCompleted;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    task.isCompleted
                        ? 'Задача "${task.title}" выполнена'
                        : 'Задача "${task.title}" не выполнена',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

