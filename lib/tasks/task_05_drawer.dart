import 'package:flutter/material.dart';

class DrawerTasks extends StatefulWidget {
  const DrawerTasks({super.key});

  @override
  State<DrawerTasks> createState() => _DrawerTasksState();
}

class _DrawerTasksState extends State<DrawerTasks> {
  int currentTask = 17;
  String lastSelected = 'None';

  void selectMenu(String title) {
    setState(() {
      lastSelected = title;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title selected')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Drawer - Task $currentTask'),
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
              PopupMenuItem(value: 17, child: Text('Task 17: Add Help menu item')),
              PopupMenuItem(value: 18, child: Text('Task 18: Change DrawerHeader title')),
              PopupMenuItem(value: 19, child: Text('Task 19: Add CircleAvatar')),
              PopupMenuItem(value: 20, child: Text('Task 20: Different SnackBar messages')),
            ],
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.menu, size: 48),
            const SizedBox(height: 16),
            const Text(
              'Open the drawer from the AppBar menu icon',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey.shade200,
              child: Text('Last selected: $lastSelected'),
            ),
            const SizedBox(height: 16),
            Text(_getTaskDescription()),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer() {
    switch (currentTask) {
      case 17:
        // Task 17: Add Help menu item
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Text(
                  'Student Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () => selectMenu('Dashboard'),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => selectMenu('Settings'),
              ),
              ListTile(
                leading: const Icon(Icons.help),
                title: const Text('Help'),
                onTap: () => selectMenu('Help'),
              ),
            ],
          ),
        );

      case 18:
        // Task 18: Change DrawerHeader title to app name
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Text(
                  'My Awesome App',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () => selectMenu('Dashboard'),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => selectMenu('Settings'),
              ),
            ],
          ),
        );

      case 19:
        // Task 19: Add CircleAvatar inside DrawerHeader
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 50, color: Colors.indigo),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Student Name',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () => selectMenu('Dashboard'),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => selectMenu('Settings'),
              ),
            ],
          ),
        );

      case 20:
        // Task 20: Different SnackBar messages per menu item
        return Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.indigo),
                child: Text(
                  'Student Menu',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.dashboard),
                title: const Text('Dashboard'),
                onTap: () {
                  setState(() => lastSelected = 'Dashboard');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('📊 Opening Dashboard...')),
                  );
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () {
                  setState(() => lastSelected = 'Settings');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('⚙️ Opening Settings...')),
                  );
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );

      default:
        return const Drawer();
    }
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 17:
        return '✅ Task 17: Added Help menu item with Icons.help';
      case 18:
        return '✅ Task 18: DrawerHeader title changed to "My Awesome App"';
      case 19:
        return '✅ Task 19: Added CircleAvatar inside DrawerHeader';
      case 20:
        return '✅ Task 20: Each menu item shows different SnackBar message';
      default:
        return '';
    }
  }
}