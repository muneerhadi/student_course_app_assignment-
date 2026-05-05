import 'package:flutter/material.dart';

class ListViewTasks extends StatefulWidget {
  const ListViewTasks({super.key});

  @override
  State<ListViewTasks> createState() => _ListViewTasksState();
}

class _ListViewTasksState extends State<ListViewTasks> {
  int currentTask = 37;

  // Base course list
  final List<String> baseCourses = [
    'Flutter Basics',
    'Dart Programming',
    'UI Design',
    'State Management',
    'Firebase Integration',
    'Final Project',
  ];

  final List<String> extraCourses = [
    'Advanced Flutter',
    'Animations',
    'Testing',
    'CI/CD',
  ];

  List<String> get courses {
    if (currentTask == 37) {
      return [...baseCourses, ...extraCourses];
    }
    return baseCourses;
  }

  void showCourseMessage(String courseName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Selected: $courseName')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView - Task $currentTask'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.task),
            onSelected: (value) {
              setState(() {
                currentTask = value;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 37, child: Text('Task 37: Add 4 more courses')),
              PopupMenuItem(value: 38, child: Text('Task 38: Add duration subtitle')),
              PopupMenuItem(value: 39, child: Text('Task 39: Add onTap SnackBar')),
              PopupMenuItem(value: 40, child: Text('Task 40: Replace Card with Container')),
            ],
          ),
        ],
      ),
      body: _buildListView(),
    );
  }

  Widget _buildListView() {
    switch (currentTask) {
      case 37:
        // Task 37: Add 3+ more course names
        return ListView.builder(
          itemCount: courses.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(courses[index]),
              ),
            );
          },
        );

      case 38:
        // Task 38: Add subtitle with course duration
        final durations = ['4 weeks', '6 weeks', '3 weeks', '5 weeks', '8 weeks', '2 weeks'];
        return ListView.builder(
          itemCount: baseCourses.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(baseCourses[index]),
                subtitle: Text('Duration: ${durations[index % durations.length]}'),
              ),
            );
          },
        );

      case 39:
        // Task 39: Add onTap to ListTile and show SnackBar
        return ListView.builder(
          itemCount: baseCourses.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(baseCourses[index]),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => showCourseMessage(baseCourses[index]),
              ),
            );
          },
        );

      case 40:
        // Task 40: Replace Card with Container and style manually
        return ListView.builder(
          itemCount: baseCourses.length,
          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.indigo.shade200),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      baseCourses[index],
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                ],
              ),
            );
          },
        );

      default:
        return const Center(child: Text('Select a task'));
    }
  }
}