import 'package:flutter/material.dart';
import 'task.dart';

void main() {
  runApp(const MyApp());
}
// Dart main() is the entry point, the shell
// runApp() a built in function that tell the browser to draw the widgets

// StatelessWidget: more like a poster, nothing gets redrawn, no functionality
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp design widget
    return MaterialApp(
      title: 'To-Do App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF6C5CE7),
        scaffoldBackgroundColor: Color(0xFFEEF0F8),
        fontFamily: 'Roboto-Regular',
      ),
      home: const MyHomePage(),
    );
  }
}

// Small helper: turns a DateTime into "May 10, 2024" without needing
// the `intl` package.
String _formatDate(DateTime date) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

// StatefulWidget more like a scoreboard, a poster with functionality
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Controls the text typed into the "Add a new task..." box.
  final TextEditingController _taskController = TextEditingController();

  // Which bottom-nav tab is selected (0 = Tasks, 1 = Statistics, 2 = Settings)
  int _selectedNavIndex = 0;

  // Our in-memory list of tasks
  final List<Task> _tasks = [
    Task(title: 'Buy groceries', date: DateTime(2024, 5, 10)),
    Task(title: 'Finish Flutter project', date: DateTime(2024, 5, 9), isDone: true),
    Task(title: 'Workout for 30 minutes', date: DateTime(2024, 5, 10)),
    Task(title: 'Read a book', date: DateTime(2024, 5, 11)),
    Task(title: 'Call mom', date: DateTime(2024, 5, 11)),
    Task(title: 'Learn Dart basics', date: DateTime(2024, 5, 8), isDone: true),
  ];

  @override
  // function: clean up controller to avoid memory leaks
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _addTask() {
    final text = _taskController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _tasks.add(Task(title: text, date: DateTime.now()));
      _taskController.clear();
    });
  }

  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF0F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEEF0F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.menu,
            color: Color(0xFF0E2557),
          ),
          onPressed: () {},
        ),
        title: const Text(
          'To-Do List',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0E2557),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.more_vert,
              color: Color(0xFF0E2557),
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              // --- Add task row ---
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _taskController,
                      onSubmitted: (_) => _addTask(),
                      decoration: InputDecoration(
                        hintText: 'Add a new task...',
                        hintStyle: const TextStyle(
                          color: Colors.grey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: _addTask,
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6C5CE7),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // --- Task list ---
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: _tasks.length,
                  itemBuilder: (context, index) {
                    final task = _tasks[index];
                    return _TaskCard(
                      title: task.title,
                      date: _formatDate(task.date),
                      isDone: task.isDone,
                      onToggle: () => _toggleTask(index),
                      onDelete: () => _deleteTask(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        onTap: (index) {
          setState(() {
            _selectedNavIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF6C5CE7),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart_outline),
            activeIcon: Icon(Icons.pie_chart),
            label: 'Statistics',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// A single rounded task card matching the mockup: circular checkbox,
// title + date, strikethrough when done, trash icon to delete.
class _TaskCard extends StatelessWidget {
  final String title;
  final String date;
  final bool isDone;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _TaskCard({
    required this.title,
    required this.date,
    required this.isDone,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          _CircleCheckbox(value: isDone, onTap: onToggle),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF0E2557),
                    decoration:
                    isDone ? TextDecoration.lineThrough : TextDecoration.none,
                    decorationColor: const Color(0xFF0E2557),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// Custom circular checkbox: empty purple-outlined circle when not done,
// filled purple circle with a white checkmark when done.
class _CircleCheckbox extends StatelessWidget {
  final bool value;
  final VoidCallback onTap;

  const _CircleCheckbox({required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: value ? const Color(0xFF6C5CE7) : Colors.transparent,
          border: Border.all(
            color: const Color(0xFF6C5CE7),
            width: 2,
          ),
        ),
        child: value
            ? const Icon(Icons.check, size: 16, color: Colors.white)
            : null,
      ),
    );
  }
}