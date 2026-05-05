import 'package:flutter/material.dart';

class ContainerTasks extends StatefulWidget {
  const ContainerTasks({super.key});

  @override
  State<ContainerTasks> createState() => _ContainerTasksState();
}

class _ContainerTasksState extends State<ContainerTasks> {
  int currentTask = 21;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Container - Task $currentTask'),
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
              PopupMenuItem(value: 21, child: Text('Task 21: Change size to 300x200')),
              PopupMenuItem(value: 22, child: Text('Task 22: Add LinearGradient')),
              PopupMenuItem(value: 23, child: Text('Task 23: Add border')),
              PopupMenuItem(value: 24, child: Text('Task 24: Change padding/margin')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildContainer(),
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

  Widget _buildContainer() {
    switch (currentTask) {
      case 21:
        // Task 21: Change width to 300 and height to 200
        return Container(
          width: 300,
          height: 200,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(blurRadius: 8, offset: Offset(2, 4), color: Colors.black26),
            ],
          ),
          child: const Text(
            '300 x 200 Container',
            style: TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        );

      case 22:
        // Task 22: Replace Colors.teal with LinearGradient
        return Container(
          width: 250,
          height: 150,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.purple, Colors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(blurRadius: 8, offset: Offset(2, 4), color: Colors.black26),
            ],
          ),
          child: const Text(
            'Gradient Background',
            style: TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        );

      case 23:
        // Task 23: Add border
        return Container(
          width: 250,
          height: 150,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black, width: 3),
            boxShadow: const [
              BoxShadow(blurRadius: 8, offset: Offset(2, 4), color: Colors.black26),
            ],
          ),
          child: const Text(
            'Container with Border',
            style: TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        );

      case 24:
        // Task 24: Change padding and margin values
        return Container(
          width: 250,
          height: 150,
          margin: const EdgeInsets.fromLTRB(10, 30, 10, 30),
          padding: const EdgeInsets.fromLTRB(30, 10, 30, 10),
          decoration: BoxDecoration(
            color: Colors.teal,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'Margin: L10,T30,R10,B30\nPadding: L30,T10,R30,B10',
            style: TextStyle(color: Colors.white, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        );

      default:
        return const SizedBox();
    }
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 21:
        return '✅ Task 21: Width changed to 300, height to 200';
      case 22:
        return '✅ Task 22: Solid color replaced with LinearGradient (purple to pink)';
      case 23:
        return '✅ Task 23: Added border: Border.all(color: Colors.black, width: 3)';
      case 24:
        return '✅ Task 24: Margin: L10,T30,R10,B30 | Padding: L30,T10,R30,B10';
      default:
        return '';
    }
  }
}