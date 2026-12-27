import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'create_goal_screen.dart';
import 'focus_view_screen.dart';
import 'history_screen.dart';
import 'break_down_screen.dart';
import 'login_screen.dart';
import 'profile_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> tasks = [];

  int selectedIndex = 0;
  bool showAllTasks = false;

  final Color backgroundColor = const Color(0xFFF8F7F0);
  final Color primaryColor = const Color(0xFF6F8F7B);
  final Color darkGreen = const Color(0xFF193B32);
  final Color cardColor = const Color(0xFFE8ECE4);
  final Color lightGreen = const Color(0xFFDDE5DA);
  final Color textColor = const Color(0xFF26352E);
  final Color secondaryTextColor = const Color(0xFF78827B);
  final Color whiteColor = const Color(0xFFFFFFFF);

  int get completedTasks =>
      tasks.where((task) => task['completed'] == true).length;

  double get progress =>
      tasks.isEmpty ? 0 : completedTasks / tasks.length;

  Map<String, dynamic>? get currentTask {
    for (final task in tasks) {
      if (task['completed'] != true) {
        return task;
      }
    }
    return null;
  }

  int completedSteps(Map<String, dynamic> task) {
    final steps = task['steps'] as List;

    return steps.where((step) => step['completed'] == true).length;
  }


  void addTask() {
    Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => const CreateGoalScreen()),
    ).then((result) {
      if (result != null) {
        setState(() {
          tasks.add(result);
        });
      }
    });
  }


  void editTask(int index) {
    final controller = TextEditingController(
      text: tasks[index]['title'],
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: backgroundColor,
        title: Text(
          'Edit Goal',
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Enter your goal',
            filled: true,
            fillColor: cardColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: secondaryTextColor),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: whiteColor,
            ),
            onPressed: () {
              final newTitle = controller.text.trim();

              if (newTitle.isNotEmpty) {
                setState(() {
                  tasks[index]['title'] = newTitle;
                });
              }

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }


  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }


  void toggleTask(int index) {
    setState(() {
      tasks[index]['completed'] =
      !(tasks[index]['completed'] == true);
    });
  }


  void addMicroStep(int taskIndex) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: backgroundColor,
        title: Text(
          'Add a Micro-Step',
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Enter a small step',
            filled: true,
            fillColor: cardColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: secondaryTextColor),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: whiteColor,
            ),
            onPressed: () {
              final title = controller.text.trim();

              if (title.isNotEmpty) {
                setState(() {
                  tasks[taskIndex]['steps'].add({
                    'title': title,
                    'completed': false,
                  });

                  tasks[taskIndex]['expanded'] = true;
                });
              }

              Navigator.pop(context);
            },
            child: const Text('Add Step'),
          ),
        ],
      ),
    );
  }


  void toggleMicroStep(int taskIndex, int stepIndex) {
    setState(() {
      final step = tasks[taskIndex]['steps'][stepIndex];

      step['completed'] = !(step['completed'] == true);
    });
  }
  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  Widget buildProgressCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: cardColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Today's Progress",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ),
              Text(
                '$completedTasks / ${tasks.length}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: lightGreen,
              valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
            ),
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Icon(
                Icons.eco_outlined,
                color: primaryColor,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                tasks.isEmpty
                    ? 'Every small step counts!'
                    : '$completedTasks of ${tasks.length} goals completed',
                style: TextStyle(
                  color: secondaryTextColor,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget buildContinueCard() {
    final task = currentTask;

    if (task == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.celebration_outlined,
                  color: primaryColor,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Text(
                  'Great job!',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'You have completed all your goals!',
              style: TextStyle(
                color: textColor,
                fontSize: 15,
              ),
            ),
          ],
        ),
      );
    }

    final steps = task['steps'] as List;

    final unfinishedSteps = steps.where(
          (step) => step['completed'] != true,
    );

    final nextStep = unfinishedSteps.isNotEmpty
        ? unfinishedSteps.first['title']
        : 'Start working on your goal';

    final taskStepProgress = steps.isEmpty
        ? 0.0
        : completedSteps(task) / steps.length;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(27),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.play_circle_outline,
                color: Colors.white,
                size: 26,
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Continue Your Task',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            task['title'],
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            steps.isEmpty
                ? 'Ready to get started'
                : 'Step ${completedSteps(task) + 1} of ${steps.length}  •  In progress',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 15),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: taskStepProgress,
              minHeight: 10,
              backgroundColor: Colors.white.withOpacity(0.35),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFDDE5DA),
              ),
            ),
          ),

          const SizedBox(height: 13),

          Text(
            'Next: $nextStep',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text(
                'Resume Task',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: whiteColor,
                foregroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
              ),
              onPressed: () {
                final index = tasks.indexOf(task);

                if (steps.isEmpty) {
                  addMicroStep(index);
                } else {
                  setState(() {
                    tasks[index]['expanded'] = true;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }


  Widget buildTaskCard(int index) {
    final task = tasks[index];
    final steps = task['steps'] as List;
    final isCompleted = task['completed'] == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: cardColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 5,
            ),

            leading: GestureDetector(
              onTap: () => toggleTask(index),
              child: Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted
                      ? primaryColor
                      : whiteColor,
                  border: Border.all(
                    color: isCompleted
                        ? primaryColor
                        : secondaryTextColor,
                    width: 2,
                  ),
                ),
                child: isCompleted
                    ? const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 24,
                )
                    : null,
              ),
            ),

            title: Text(
              task['title'],
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textColor,
                decoration: isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),

            subtitle: Text(
              isCompleted
                  ? 'Completed'
                  : steps.isEmpty
                  ? 'Not started'
                  : '${completedSteps(task)} of ${steps.length} steps completed',
              style: TextStyle(
                color: secondaryTextColor,
                fontSize: 13,
              ),
            ),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.edit_outlined,
                    color: primaryColor,
                    size: 21,
                  ),
                  tooltip: 'Edit goal',
                  onPressed: () => editTask(index),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent.withOpacity(0.8),
                    size: 21,
                  ),
                  tooltip: 'Delete goal',
                  onPressed: () => deleteTask(index),
                ),
              ],
            ),
          ),

          ExpansionTile(
            key: ValueKey(
              '${task['title']}_${task['expanded']}',
            ),
            initiallyExpanded: task['expanded'] == true,
            iconColor: primaryColor,
            collapsedIconColor: secondaryTextColor,
            tilePadding: const EdgeInsets.symmetric(horizontal: 16),
            title: Text(
              'Micro-Steps (${completedSteps(task)}/${steps.length})',
              style: TextStyle(
                color: darkGreen,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
            onExpansionChanged: (expanded) {
              setState(() {
                task['expanded'] = expanded;
              });
            },
            children: [
              if (steps.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No steps added yet. Start with one small step!',
                    style: TextStyle(
                      color: secondaryTextColor,
                    ),
                  ),
                ),

              ...List.generate(steps.length, (stepIndex) {
                final step = steps[stepIndex];

                return CheckboxListTile(
                  value: step['completed'] == true,
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: primaryColor,
                  title: Text(
                    step['title'],
                    style: TextStyle(
                      color: textColor,
                      decoration: step['completed'] == true
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  onChanged: (_) {
                    toggleMicroStep(index, stepIndex);
                  },
                );
              }),

              Padding(
                padding: const EdgeInsets.fromLTRB(14, 5, 14, 15),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    icon: Icon(
                      Icons.add,
                      color: primaryColor,
                    ),
                    label: Text(
                      'Add Micro-Step',
                      style: TextStyle(color: primaryColor),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: primaryColor.withOpacity(0.5),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () => addMicroStep(index),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget buildTasksSection() {
    final visibleTasks = showAllTasks || tasks.length <= 3
        ? tasks
        : tasks.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Your Tasks',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
            ),

            if (tasks.length > 3)
              TextButton(
                onPressed: () {
                  setState(() {
                    showAllTasks = !showAllTasks;
                  });
                },
                child: Text(
                  showAllTasks ? 'Show Less' : 'See All',
                  style: TextStyle(
                    color: primaryColor,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 12),

        if (tasks.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 35,
              horizontal: 20,
            ),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cardColor),
            ),
            child: Column(
              children: [
                Icon(
                  Icons.spa_outlined,
                  size: 50,
                  color: primaryColor,
                ),
                const SizedBox(height: 12),
                Text(
                  'No goals yet 🌱',
                  style: TextStyle(
                    color: darkGreen,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Start small. Add your first goal and build your routine!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: secondaryTextColor,
                  ),
                ),
              ],
            ),
          )
        else
          ...visibleTasks.map((task) {
            final index = tasks.indexOf(task);
            return buildTaskCard(index);
          }),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.add, size: 28),
            label: const Text(
              'Start a New Goal',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: whiteColor,
              padding: const EdgeInsets.symmetric(vertical: 17),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(17),
              ),
            ),
            onPressed: addTask,
          ),
        ),
      ],
    );
  }


  Widget buildHomePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hi, Sara! 👋',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            'Ready to make a little progress today?',
            style: TextStyle(
              fontSize: 16,
              color: secondaryTextColor,
            ),
          ),

          const SizedBox(height: 22),


          buildContinueCard(),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.timer_outlined),
              label: const Text(
                'Start Focus Session',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FocusViewScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.spa_outlined),
              label: const Text(
                'Break Down Goal',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: lightGreen,
                foregroundColor: darkGreen,
                padding: const EdgeInsets.symmetric(vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BreakDownScreen(),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 18),

          buildProgressCard(),


          const SizedBox(height: 25),

          buildTasksSection(),
        ],
      ),
    );
  }


  Widget buildHistoryPage() {
    final completed = tasks.where(
          (task) => task['completed'] == true,
    ).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'History',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Your completed goals',
            style: TextStyle(
              fontSize: 16,
              color: secondaryTextColor,
            ),
          ),

          const SizedBox(height: 22),

          if (completed.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: cardColor),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.history,
                    size: 45,
                    color: primaryColor,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Nothing here yet',
                    style: TextStyle(
                      color: darkGreen,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your completed goals will appear here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: secondaryTextColor,
                    ),
                  ),
                ],
              ),
            )
          else
            ...completed.map(
                  (task) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cardColor),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: primaryColor,
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(
                    task['title'],
                    style: TextStyle(
                      color: darkGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    'Completed',
                    style: TextStyle(color: secondaryTextColor),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }


  Widget buildProfilePage() {
    final user = FirebaseAuth.instance.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          const SizedBox(height: 20),

          CircleAvatar(
            radius: 48,
            backgroundColor: cardColor,
            child: Icon(
              Icons.person_outline,
              size: 55,
              color: primaryColor,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            'My Profile',
            style: TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            user?.displayName ?? 'MicroRoutine User',
            style: TextStyle(
              color: secondaryTextColor,
              fontSize: 16,
            ),
          ),

          if (user?.email != null) ...[
            const SizedBox(height: 4),
            Text(
              user!.email!,
              style: TextStyle(
                color: secondaryTextColor,
                fontSize: 14,
              ),
            ),
          ],

          const SizedBox(height: 30),

          Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardColor),
            ),
            child: ListTile(
              leading: Icon(Icons.flag_outlined, color: primaryColor),
              title: Text('Total Goals', style: TextStyle(color: darkGreen)),
              trailing: Text(
                '${tasks.length}',
                style: TextStyle(
                  color: darkGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardColor),
            ),
            child: ListTile(
              leading:
              Icon(Icons.check_circle_outline, color: primaryColor),
              title:
              Text('Completed Goals', style: TextStyle(color: darkGreen)),
              trailing: Text(
                '$completedTasks',
                style: TextStyle(
                  color: darkGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardColor),
            ),
            child: ListTile(
              leading: Icon(Icons.settings_outlined, color: primaryColor),
              title:
              Text('Account Settings', style: TextStyle(color: darkGreen)),
              trailing:
              Icon(Icons.chevron_right, color: secondaryTextColor),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Coming soon')),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text(
                'Log Out',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(17),
                ),
              ),
              onPressed: logout,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHomePage(),
      const HistoryScreen(),
      ProfileScreen(
        totalGoals: tasks.length,
        completedGoals: completedTasks,
      ),
    ];

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        titleSpacing: 20,
        title: Row(
          children: [
            Icon(
              Icons.psychology_outlined,
              color: primaryColor,
              size: 30,
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MicroRoutine',
                  style: TextStyle(
                    color: darkGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
                Text(
                  'Small Steps. Real Progress.',
                  style: TextStyle(
                    color: secondaryTextColor,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none,
              color: darkGreen,
              size: 27,
            ),
            tooltip: 'Notifications',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No new notifications'),
                ),
              );
            },
          ),

          IconButton(
            icon: Icon(
              Icons.person_outline,
              color: darkGreen,
              size: 27,
            ),
            tooltip: 'Profile',
            onPressed: () {
              setState(() {
                selectedIndex = 2;
              });
            },
          ),

          const SizedBox(width: 8),
        ],
      ),

      body: pages[selectedIndex],

      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFF0F1EA),
        elevation: 0,
        selectedIndex: selectedIndex,
        indicatorColor: lightGreen,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
