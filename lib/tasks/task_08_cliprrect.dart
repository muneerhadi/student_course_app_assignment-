import 'package:flutter/material.dart';

class ClipRRectTasks extends StatefulWidget {
  const ClipRRectTasks({super.key});

  @override
  State<ClipRRectTasks> createState() => _ClipRRectTasksState();
}

class _ClipRRectTasksState extends State<ClipRRectTasks> {
  int currentTask = 29;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ClipRRect - Task $currentTask'),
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
              PopupMenuItem(value: 29, child: Text('Task 29: Change radius to 8,40,80')),
              PopupMenuItem(value: 30, child: Text('Task 30: Replace with Image.network')),
              PopupMenuItem(value: 31, child: Text('Task 31: BorderRadius.only corners')),
              PopupMenuItem(value: 32, child: Text('Task 32: Wrap with SizedBox')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildClipRRect(),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade200,
              child: Text(_getTaskDescription(), textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClipRRect() {
    switch (currentTask) {
      case 29:
        // Task 29: Change borderRadius to 8, 40, 80
        return Column(
          children: [
            _buildRoundedBox(8, 'Radius: 8px'),
            const SizedBox(height: 16),
            _buildRoundedBox(40, 'Radius: 40px'),
            const SizedBox(height: 16),
            _buildRoundedBox(80, 'Radius: 80px'),
          ],
        );

      case 30:
        // Task 30: Replace Container child with Image.network
        return ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            'https://picsum.photos/id/100/300/200',
            width: 300,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 300,
                height: 200,
                color: Colors.grey,
                child: const Icon(Icons.error, size: 50),
              );
            },
          ),
        );

      case 31:
        // Task 31: BorderRadius.only top-left and bottom-right
        return ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
          child: Container(
            width: 300,
            height: 200,
            color: Colors.deepOrange,
            alignment: Alignment.center,
            child: const Text(
              'Top-Left & Bottom-Right\nRounded Corners',
              style: TextStyle(color: Colors.white, fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ),
        );

      case 32:
        // Task 32: Wrap ClipRRect with SizedBox to see size effects
        return SizedBox(
          width: 200,
          height: 200,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Container(
              color: Colors.purple,
              alignment: Alignment.center,
              child: const Text(
                'Clipped to 200x200',
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );

      default:
        return const SizedBox();
    }
  }

  Widget _buildRoundedBox(double radius, String label) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: 250,
        height: 80,
        color: Colors.teal,
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 29:
        return '✅ Task 29: Showing rounded corners with radius 8, 40, 80';
      case 30:
        return '✅ Task 30: Container replaced with Image.network (rounded)';
      case 31:
        return '✅ Task 31: Only top-left and bottom-right corners rounded';
      case 32:
        return '✅ Task 32: ClipRRect wrapped with SizedBox (200x200)';
      default:
        return '';
    }
  }
}