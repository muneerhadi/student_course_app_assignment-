import 'package:flutter/material.dart';

class TextFieldTasks extends StatefulWidget {
  const TextFieldTasks({super.key});

  @override
  State<TextFieldTasks> createState() => _TextFieldTasksState();
}

class _TextFieldTasksState extends State<TextFieldTasks> {
  int currentTask = 45;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String greeting = '';
  String errorMessage = '';

  void updateGreeting() {
    if (currentTask == 48 && nameController.text.isEmpty) {
      setState(() {
        errorMessage = 'Please enter your name';
        greeting = '';
      });
      return;
    }

    setState(() {
      errorMessage = '';
      greeting = 'Hello, ${nameController.text}!';
    });
  }

  void clearFields() {
    nameController.clear();
    if (currentTask == 45 || currentTask == 46 || currentTask == 47 || currentTask == 48) {
      emailController.clear();
    }
    setState(() {
      greeting = '';
      errorMessage = '';
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TextField - Task $currentTask'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.task),
            onSelected: (value) {
              setState(() {
                currentTask = value;
                greeting = '';
                errorMessage = '';
                nameController.clear();
                emailController.clear();
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 45, child: Text('Task 45: Add email field')),
              PopupMenuItem(value: 46, child: Text('Task 46: Email keyboard type')),
              PopupMenuItem(value: 47, child: Text('Task 47: Clear field after button')),
              PopupMenuItem(value: 48, child: Text('Task 48: Show error if empty')),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: clearFields,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNameField(),
            const SizedBox(height: 16),
            if (currentTask == 45 || currentTask == 46) _buildEmailField(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: updateGreeting,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 50),
              ),
              child: const Text('Show Greeting', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 24),
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            if (greeting.isNotEmpty)
              Text(
                greeting,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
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

  Widget _buildNameField() {
    return TextField(
      controller: nameController,
      decoration: const InputDecoration(
        labelText: 'Student name',
        hintText: 'Enter your full name',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.person),
      ),
    );
  }

  Widget _buildEmailField() {
    return TextField(
      controller: emailController,
      keyboardType: currentTask == 46 ? TextInputType.emailAddress : TextInputType.text,
      decoration: const InputDecoration(
        labelText: 'Student email',
        hintText: 'Enter your email',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.email),
      ),
    );
  }

  String _getTaskDescription() {
    switch (currentTask) {
      case 45:
        return '✅ Task 45: Added second TextField for student email';
      case 46:
        return '✅ Task 46: Email field has keyboardType: TextInputType.emailAddress';
      case 47:
        return '✅ Task 47: Click refresh icon to clear fields (nameController.clear())';
      case 48:
        return '✅ Task 48: Shows error message if name field is empty';
      default:
        return '';
    }
  }
}