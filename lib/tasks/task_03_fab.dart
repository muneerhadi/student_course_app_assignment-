import 'package:flutter/material.dart';

class FabTasks extends StatefulWidget {
  const FabTasks({super.key});

  @override
  State<FabTasks> createState() => _FabTasksState();
}

class _FabTasksState extends State<FabTasks> {
  int currentTask = 9;
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('FAB - Task $currentTask'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.task),
            onSelected: (value) {
              setState(() {
                currentTask = value;
                if (value != 10) counter = 0;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 9, child: Text('Task 9: Change icon to favorite')),
              PopupMenuItem(value: 10, child: Text('Task 10: Decrease counter')),
              PopupMenuItem(value: 11, child: Text('Task 11: Change tooltip')),
              PopupMenuItem(value: 12, child: Text('Task 12: Change FAB position')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Button pressed: $counter times',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Text(_getTaskDescription()),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(),
      floatingActionButtonLocation: currentTask == 12
          ? FloatingActionButtonLocation.centerFloat
          : FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildFAB() {
    switch (currentTask) {
      case 9:
        // Task 9: Change icon to favorite
        return FloatingActionButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          tooltip: 'Add favorite',
          child: const Icon(Icons.favorite),
        );

      case 10:
        // Task 10: Make counter decrease
        return FloatingActionButton(
          onPressed: () {
            setState(() {
              if (counter > 0) counter--;
            });
          },
          tooltip: 'Decrease',
          child: const Icon(Icons.remove),
        );

      case 11:
        // Task 11: Change tooltip
        return FloatingActionButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          tooltip: 'Add one',
          child: const Icon(Icons.add),
        );

      case 12:
        // Task 12: Change position to centerFloat
        return FloatingActionButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          tooltip: 'Centered FAB',
          child: const Icon(Icons.center_focus_strong),
        );

      default:
        return FloatingActionButton(
          onPressed: () {
            setState(() {
              counter++;
            });
          },
          child: const Icon(Icons.add),
        );
    }
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 9:
        return '✅ Task 9: FAB icon changed to Icons.favorite';
      case 10:
        return '✅ Task 10: FAB now decreases counter (remove icon)';
      case 11:
        return '✅ Task 11: Tooltip changed to "Add one"';
      case 12:
        return '✅ Task 12: FAB position changed to centerFloat';
      default:
        return '';
    }
  }
}