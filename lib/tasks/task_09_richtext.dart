import 'package:flutter/material.dart';

class RichTextTasks extends StatefulWidget {
  const RichTextTasks({super.key});

  @override
  State<RichTextTasks> createState() => _RichTextTasksState();
}

class _RichTextTasksState extends State<RichTextTasks> {
  int currentTask = 33;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('RichText - Task $currentTask'),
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
              PopupMenuItem(value: 33, child: Text('Task 33: Change to course name (green)')),
              PopupMenuItem(value: 34, child: Text('Task 34: Add italic style')),
              PopupMenuItem(value: 35, child: Text('Task 35: Change fontSize for one span')),
              PopupMenuItem(value: 36, child: Text('Task 36: Rewrite using Text.rich')),
            ],
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildRichText(),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.grey.shade200,
                child: Text(_getTaskDescription(), textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRichText() {
    switch (currentTask) {
      case 33:
        // Task 33: Change "RichText" to course name and make it green
        return RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, color: Colors.black87),
            children: [
              TextSpan(text: 'Welcome to '),
              TextSpan(
                text: 'Flutter Development',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              TextSpan(text: ' course!'),
            ],
          ),
        );

      case 34:
        // Task 34: Add italic style
        return RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, color: Colors.black87),
            children: [
              TextSpan(text: 'This is '),
              TextSpan(
                text: 'italic',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              TextSpan(text: ' and this is '),
              TextSpan(
                text: 'bold',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: ' text.'),
            ],
          ),
        );

      case 35:
        // Task 35: Make one span fontSize 26
        return RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, color: Colors.black87),
            children: [
              TextSpan(text: 'Normal text, '),
              TextSpan(
                text: 'BIG TEXT (size 26)',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              TextSpan(text: ', back to normal.'),
            ],
          ),
        );

      case 36:
        // Task 36: Rewrite using Text.rich
        return Text.rich(
          TextSpan(
            style: const TextStyle(fontSize: 22, color: Colors.black87),
            children: const [
              TextSpan(text: 'Using '),
              TextSpan(
                text: 'Text.rich',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple),
              ),
              TextSpan(text: ' is simpler for this case!'),
            ],
          ),
        );

      default:
        return const Text('Select a task');
    }
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 33:
        return '✅ Task 33: "Flutter Development" in green';
      case 34:
        return '✅ Task 34: Added italic style to one word';
      case 35:
        return '✅ Task 35: One span has fontSize 26';
      case 36:
        return '✅ Task 36: Reimplemented using Text.rich';
      default:
        return '';
    }
  }
}