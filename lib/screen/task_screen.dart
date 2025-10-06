import 'package:flutter/material.dart';

class TaskScreen extends StatelessWidget {
  final List<Map<String, String>> suggestedTasks;
  final List<Map<String, String>> currentTasks;
  final List<Map<String, String>> completedTasks;

  const TaskScreen({
    super.key,
    required this.suggestedTasks,
    required this.currentTasks,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> allTasks = [
      ...suggestedTasks.map((e) => {
        'title': e['title']!,
        'description': e['description']!,
        'status': 'Suggested',
      }),
      ...currentTasks.map((e) => {
        'title': e['title']!,
        'description': e['description']!,
        'status': 'Ongoing',
      }),
      ...completedTasks.map((e) => {
        'title': e['title']!,
        'description': e['description']!,
        'status': 'Completed',
      }),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("All Tasks"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allTasks.length,
        itemBuilder: (context, index) {
          final task = allTasks[index];
          final color = task['status'] == 'Completed'
              ? Colors.blue[100]
              : task['status'] == 'Ongoing'
              ? Colors.purple[100]
              : Colors.orange[100];

          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            color: color,
            child: ListTile(
              title: Text(
                task['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(task['description']!),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  task['status']!,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
