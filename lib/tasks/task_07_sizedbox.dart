import 'package:flutter/material.dart';

class SizedBoxTasks extends StatefulWidget {
  const SizedBoxTasks({super.key});

  @override
  State<SizedBoxTasks> createState() => _SizedBoxTasksState();
}

class _SizedBoxTasksState extends State<SizedBoxTasks> {
  int currentTask = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SizedBox - Task $currentTask'),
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
              PopupMenuItem(value: 25, child: Text('Task 25: Change height to 8,40,80')),
              PopupMenuItem(value: 26, child: Text('Task 26: Add Row with SizedBox.width')),
              PopupMenuItem(value: 27, child: Text('Task 27: Fixed button 300x60')),
              PopupMenuItem(value: 28, child: Text('Task 28: Compare SizedBox & Padding')),
            ],
          ),
        ],
      ),
      body: Center(
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    switch (currentTask) {
      case 25:
        // Task 25: Change SizedBox height to 8, 40, 80
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Text 1', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Container(color: Colors.red, height: 20, width: 100),
            const SizedBox(height: 40),
            Container(color: Colors.green, height: 20, width: 100),
            const SizedBox(height: 80),
            Container(color: Colors.blue, height: 20, width: 100),
            const SizedBox(height: 16),
            const Text('Heights: 8px, 40px, 80px between colored boxes'),
          ],
        );

      case 26:
        // Task 26: Add Row with SizedBox(width: 20) between icons
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.android, size: 48),
                const SizedBox(width: 20),
                const Icon(Icons.apple, size: 48),
                const SizedBox(width: 20),
                const Icon(Icons.window, size: 48),
              ],
            ),
            const SizedBox(height: 24),
            const Text('20px horizontal spacing between icons'),
          ],
        );

      case 27:
        // Task 27: Fixed size button 300x60
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 60,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                ),
                child: const Text('Fixed Size Button 300x60', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Button forced to 300x60 using SizedBox'),
          ],
        );

      case 28:
        // Task 28: Replace SizedBox spacing with Padding and compare
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('SizedBox (exact space):', style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              children: [
                const Text('Top'),
                const SizedBox(height: 30),
                Container(color: Colors.blue, height: 50, width: 200),
                const SizedBox(height: 30),
                const Text('Bottom'),
              ],
            ),
            const Divider(height: 40),
            const Text('Padding (space inside parent):', style: TextStyle(fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Container(color: Colors.green, height: 50, width: 200),
            ),
            const Text('SizedBox adds EXTERNAL gap, Padding adds INTERNAL space'),
          ],
        );

      default:
        return const SizedBox();
    }
  }
}