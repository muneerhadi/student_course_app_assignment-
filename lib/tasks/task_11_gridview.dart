import 'package:flutter/material.dart';

class GridViewTasks extends StatefulWidget {
  const GridViewTasks({super.key});

  @override
  State<GridViewTasks> createState() => _GridViewTasksState();
}

class _GridViewTasksState extends State<GridViewTasks> {
  int currentTask = 41;

  final List<IconData> icons = const [
    Icons.phone_android,
    Icons.laptop,
    Icons.watch,
    Icons.headphones,
    Icons.camera_alt,
    Icons.tablet,
  ];

  final List<String> iconLabels = [
    'Phone',
    'Laptop',
    'Watch',
    'Headphones',
    'Camera',
    'Tablet',
  ];

  final List<String> courseModules = [
    'Module 1:\nIntro',
    'Module 2:\nDart',
    'Module 3:\nWidgets',
    'Module 4:\nState',
    'Module 5:\nFirebase',
    'Module 6:\nProject',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GridView - Task $currentTask'),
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
              PopupMenuItem(value: 41, child: Text('Task 41: Change crossAxisCount to 3')),
              PopupMenuItem(value: 42, child: Text('Task 42: Add text labels under icons')),
              PopupMenuItem(value: 43, child: Text('Task 43: Alternate colors (even/odd)')),
              PopupMenuItem(value: 44, child: Text('Task 44: Course modules grid')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: _buildGridView(),
      ),
    );
  }

  Widget _buildGridView() {
    int crossAxisCount = (currentTask == 41) ? 3 : 2;

    switch (currentTask) {
      case 41:
        // Task 41: Change crossAxisCount from 2 to 3
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: icons.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icons[index], size: 40, color: Colors.indigo),
            );
          },
        );

      case 42:
        // Task 42: Add text labels under each icon using Column
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: icons.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icons[index], size: 48, color: Colors.indigo),
                  const SizedBox(height: 12),
                  Text(
                    iconLabels[index],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          },
        );

      case 43:
        // Task 43: Change tile color based on index (even blue, odd green)
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: icons.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                color: index % 2 == 0 ? Colors.blue.shade100 : Colors.green.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icons[index], size: 48, color: Colors.indigo),
                  const SizedBox(height: 8),
                  Text(iconLabels[index]),
                ],
              ),
            );
          },
        );

      case 44:
        // Task 44: Create grid of course modules
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: courseModules.length,
          itemBuilder: (context, index) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo.shade600, Colors.indigo.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(blurRadius: 4, offset: Offset(2, 2), color: Colors.black26),
                ],
              ),
              child: Center(
                child: Text(
                  courseModules[index],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },
        );

      default:
        return const Center(child: Text('Select a task'));
    }
  }
}