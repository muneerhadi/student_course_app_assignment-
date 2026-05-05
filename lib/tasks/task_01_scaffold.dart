import 'package:flutter/material.dart';

class ScaffoldTasks extends StatefulWidget {
  const ScaffoldTasks({super.key});

  @override
  State<ScaffoldTasks> createState() => _ScaffoldTasksState();
}

class _ScaffoldTasksState extends State<ScaffoldTasks> {
  int currentTask = 1; // 1, 2, 3, or 4

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentTask == 1 ? Colors.amber.shade100 : null,
      appBar: AppBar(
        title: Text('Scaffold - Task $currentTask'),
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
              PopupMenuItem(value: 1, child: Text('Task 1: Change BG Color')),
              PopupMenuItem(value: 2, child: Text('Task 2: Name & Student ID')),
              PopupMenuItem(
                value: 3,
                child: Text('Task 3: Two Texts with Column'),
              ),
              PopupMenuItem(value: 4, child: Text('Task 4: Remove Scaffold')),
            ],
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    switch (currentTask) {
      case 1:
        // Task 1: Change background color to Colors.amber.shade100
        return const Center(
          child: Text(
            'Background color is amber.shade100',
            style: TextStyle(fontSize: 20),
          ),
        );

      case 2:
        // Task 2: Replace body text with your full name and student ID
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Muneer Hadi',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Student ID: CS-2026-701', style: TextStyle(fontSize: 18)),
            ],
          ),
        );

      case 3:
        // Task 3: Add a second Text widget using Column
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('First Text box', style: TextStyle(fontSize: 22)),
              SizedBox(height: 16),
              Text(
                'Second Text box',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        );

      case 4:
        // Task 4: Try removing Scaffold - This shows what happens
        // Without Scaffold, AppBar cannot be placed properly
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Without Scaffold:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Container(
                color: Colors.red.shade100,
                padding: const EdgeInsets.all(16),
                child: const Text(
                  'AppBar cannot be placed directly in MaterialApp home without Scaffold.\nThis causes layout issues.',
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        );

      default:
        return const Center(child: Text('Select a task'));
    }
  }
}
