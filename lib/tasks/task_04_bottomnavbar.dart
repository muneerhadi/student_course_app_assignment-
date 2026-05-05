import 'package:flutter/material.dart';

void main() {
  runApp(const BottomNavApp());
}

class BottomNavApp extends StatelessWidget {
  const BottomNavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BottomNavBar Tasks 13-16',
      home: BottomNavTasksScreen(),
    );
  }
}

class BottomNavTasksScreen extends StatefulWidget {
  const BottomNavTasksScreen({super.key});

  @override
  State<BottomNavTasksScreen> createState() => _BottomNavTasksScreenState();
}

class _BottomNavTasksScreenState extends State<BottomNavTasksScreen> {
  int currentTask = 13;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BottomNavBar - Task $currentTask'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          PopupMenuButton<int>(
            icon: const Icon(Icons.switch_account),
            onSelected: (value) {
              setState(() {
                currentTask = value;
                selectedIndex = 0;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 13, child: Text('Task 13: Add Settings tab')),
              PopupMenuItem(value: 14, child: Text('Task 14: Different colors per tab')),
              PopupMenuItem(value: 15, child: Text('Task 15: selectedItemColor indigo')),
              PopupMenuItem(value: 16, child: Text('Task 16: Different widgets per tab')),
            ],
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBody() {
    switch (currentTask) {
      case 13:
        // Task 13: Add Settings tab (4 tabs)
        const pages = ['Home', 'Courses', 'Profile', 'Settings'];
        return Center(
          child: Text(
            pages[selectedIndex],
            style: const TextStyle(fontSize: 32),
          ),
        );

      case 14:
        // Task 14: Different colors per tab
        final List<Color> tabColors = [
          Colors.red.shade100,
          Colors.green.shade100,
          Colors.blue.shade100,
        ];
        return Container(
          color: tabColors[selectedIndex],
          child: Center(
            child: Text(
              'Tab ${selectedIndex + 1}',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
        );

      case 15:
        // Task 15: selectedItemColor indigo
        const pages = ['Home', 'Courses', 'Profile'];
        return Center(
          child: Text(
            pages[selectedIndex],
            style: const TextStyle(fontSize: 32),
          ),
        );

      case 16:
        // Task 16: Different widgets per tab
        return _buildDifferentWidgets();

      default:
        return const Center(
          child: Text('Select a task from the menu'),
        );
    }
  }

  Widget _buildBottomNavBar() {
    switch (currentTask) {
      case 13:
        // Task 13: 4 tabs including Settings
        return BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        );

      case 14:
        // Task 14: Different colors (no extra styling here, colors in body)
        return BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        );

      case 15:
        // Task 15: selectedItemColor indigo
        return BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        );

      case 16:
        // Task 16: Different widgets per tab
        return BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        );

      default:
        return BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Courses',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        );
    }
  }

  Widget _buildDifferentWidgets() {
    switch (selectedIndex) {
      case 0:
        // Home tab - Welcome card
        return Container(
          color: Colors.blue.shade50,
          child: const Center(
            child: Card(
              margin: EdgeInsets.all(20),
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.home, size: 64, color: Colors.indigo),
                    SizedBox(height: 16),
                    Text(
                      'Welcome to Home!',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'This is the Home Tab',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

      case 1:
        // Courses tab - List of courses
        return ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            const courses = [
              'Flutter Basics',
              'Dart Programming',
              'UI/UX Design',
              'State Management',
              'Firebase Integration',
            ];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(courses[index]),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            );
          },
        );

      case 2:
        // Profile tab - Profile card
        return const Center(
          child: Card(
            margin: EdgeInsets.all(20),
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.indigo,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'John Doe',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Student ID: CS-2024-001',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Flutter Developer',
                    style: TextStyle(fontSize: 14, color: Colors.indigo),
                  ),
                ],
              ),
            ),
          ),
        );

      default:
        return const SizedBox();
    }
  }
} 