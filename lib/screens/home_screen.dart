import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> tasks = [];

  Future<void> addGoal() async {
    final controller = TextEditingController();

    final goal = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Add a Goal'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'What do you want to accomplish?',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  Navigator.pop(context, controller.text.trim());
                }
              },
              child: const Text('Add Goal'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (goal != null && goal.isNotEmpty) {
      setState(() {
        tasks.add({
          'title': goal,
          'completed': false,
        });
      });
    }
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index]['completed'] = !tasks[index]['completed'];
    });
  }

  int get completedTasks {
    return tasks.where((task) => task['completed'] == true).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'MicroRoutine',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 20),

              // Welcome heading
              const Text(
                'Welcome to MicroRoutine! 🌱',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Let’s make progress, one small step at a time.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 35),

              // Add goal card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Icon(
                      Icons.flag_outlined,
                      size: 40,
                      color: AppColors.primary,
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      'What would you like to accomplish today?',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Break your goals into small, manageable steps.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton.icon(
                        onPressed: addGoal,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Goal'),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Tasks heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    'Your Tasks',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  if (tasks.isNotEmpty)
                    Text(
                      '$completedTasks/${tasks.length} completed',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 15),

              // Empty state
              if (tasks.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No tasks yet. Start by adding your first goal!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),

              // Task list
              ...tasks.asMap().entries.map((entry) {
                final index = entry.key;
                final task = entry.value;

                final isCompleted = task['completed'] == true;

                return Card(
                  color: AppColors.background,
                  elevation: 1,
                  margin: const EdgeInsets.only(bottom: 12),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(
                      color: AppColors.primary.withOpacity(0.2),
                    ),
                  ),

                  child: CheckboxListTile(
                    value: isCompleted,
                    onChanged: (_) => toggleTask(index),

                    activeColor: AppColors.primary,

                    title: Text(
                      task['title'],
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    secondary: const Icon(
                      Icons.flag_outlined,
                      color: AppColors.primary,
                    ),

                    controlAffinity:
                    ListTileControlAffinity.leading,
                  ),
                );
              }),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }git pull
}