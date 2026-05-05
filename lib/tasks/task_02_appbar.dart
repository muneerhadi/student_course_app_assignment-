import 'package:flutter/material.dart';

class AppBarTasks extends StatefulWidget {
  const AppBarTasks({super.key});

  @override
  State<AppBarTasks> createState() => _AppBarTasksState();
}

class _AppBarTasksState extends State<AppBarTasks> {
  int currentTask = 5; // 5, 6, 7, 8

  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Task $currentTask',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(_getTaskDescription()),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                setState(() {});
              },
              child: const Text('Reset / Refresh'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Select Task', style: TextStyle(fontSize: 20)),
                  const Divider(),
                  ListTile(
                    title: const Text('Task 5: Change title to Student Dashboard'),
                    onTap: () => setState(() => currentTask = 5),
                  ),
                  ListTile(
                    title: const Text('Task 6: Add Notifications IconButton'),
                    onTap: () => setState(() => currentTask = 6),
                  ),
                  ListTile(
                    title: const Text('Task 7: Set centerTitle: true'),
                    onTap: () => setState(() => currentTask = 7),
                  ),
                  ListTile(
                    title: const Text('Task 8: Change leading to back icon'),
                    onTap: () => setState(() => currentTask = 8),
                  ),
                ],
              ),
            ),
          );
        },
        child: const Icon(Icons.switch_account),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    switch (currentTask) {
      case 5:
        // Task 5: Change title to Student Dashboard
        return AppBar(
          title: const Text('Student Dashboard'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        );

      case 6:
        // Task 6: Add notifications IconButton
        return AppBar(
          title: const Text('AppBar Example'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => showMessage('Search pressed'),
            ),
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () => showMessage('Notifications pressed'),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () => showMessage('Menu pressed'),
            ),
          ],
        );

      case 7:
        // Task 7: Set centerTitle: true
        return AppBar(
          title: const Text('Centered Title'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
          actions: const [
            Icon(Icons.search),
            SizedBox(width: 16),
          ],
        );

      case 8:
        // Task 8: Change leading to back icon and print message
        return AppBar(
          title: const Text('Back Button Demo'),
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => showMessage('Back pressed'),
          ),
        );

      default:
        return AppBar(title: const Text('AppBar Example'));
    }
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 5:
        return '✅ Task 5 complete: AppBar title changed to "Student Dashboard"';
      case 6:
        return '✅ Task 6 complete: Added Notifications IconButton in actions';
      case 7:
        return '✅ Task 7 complete: Title is now centered (centerTitle: true)';
      case 8:
        return '✅ Task 8 complete: Leading icon changed to arrow_back with message on tap';
      default:
        return '';
    }
  }
}