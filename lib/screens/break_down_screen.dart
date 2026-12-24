
import 'package:flutter/material.dart';

class BreakDownScreen extends StatefulWidget {
  const BreakDownScreen({super.key});

  @override
  State<BreakDownScreen> createState() => _BreakDownScreenState();
}

class _BreakDownScreenState extends State<BreakDownScreen> {
  final Color cream = const Color(0xFFF8F7F0);
  final Color darkGreen = const Color(0xFF193B32);
  final Color sage = const Color(0xFFE8ECE4);
  final Color mutedGreen = const Color(0xFF6F8F7B);

  final TextEditingController goalController =
  TextEditingController(text: 'Complete my assignment');

  final List<String> steps = [
    'Open the assignment instructions',
    'Gather notes and resources',
    'Complete the first question',
    'Review the answers',
    'Submit the assignment',
  ];

  final Set<int> completedSteps = {0, 1};

  int get completedCount => completedSteps.length;

  double get progress =>
      steps.isEmpty ? 0 : completedCount / steps.length;

  void toggleStep(int index, bool? value) {
    setState(() {
      if (value == true) {
        completedSteps.add(index);
      } else {
        completedSteps.remove(index);
      }
    });
  }

  void showStepDialog({int? index}) {
    final controller = TextEditingController(
      text: index == null ? '' : steps[index],
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: cream,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            index == null ? 'Add a Micro-Step' : 'Edit Micro-Step',
            style: TextStyle(
              color: darkGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Write a small task...',
              filled: true,
              fillColor: sage,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text('Cancel', style: TextStyle(color: mutedGreen)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final text = controller.text.trim();

                if (text.isEmpty) return;

                setState(() {
                  if (index == null) {
                    steps.add(text);
                  } else {
                    steps[index] = text;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    goalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Stack(
          children: [
            // Decorative soft green shape
            Positioned(
              top: -65,
              right: -65,
              child: Container(
                height: 180,
                width: 180,
                decoration: BoxDecoration(
                  color: const Color(0xFFDDE5DA),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),

            Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 20, 8),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(
                          Icons.arrow_back_ios_new,
                          color: darkGreen,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.eco, color: mutedGreen, size: 25),
                      const SizedBox(width: 7),
                      Text(
                        'MicroRoutine',
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 40),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                    children: [
                      Text(
                        'Break It Down',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Big goal card
                      Container(
                        padding: const EdgeInsets.all(19),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE5EBD9),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 76,
                              width: 76,
                              decoration: BoxDecoration(
                                color: const Color(0xFFD1DFC5),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Icon(
                                Icons.track_changes,
                                color: darkGreen,
                                size: 43,
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Your Big Goal',
                                    style: TextStyle(
                                      color: darkGreen,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  TextField(
                                    controller: goalController,
                                    maxLines: 2,
                                    style: TextStyle(
                                      color: darkGreen,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 19,
                                    ),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  ),
                                  Text(
                                    'Big goals become easier, one step at a time.',
                                    style: TextStyle(
                                      color: darkGreen.withValues(alpha: 0.75),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Progress heading
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Your Micro-Steps',
                            style: TextStyle(
                              color: darkGreen,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE5EBD9),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Text(
                              '$completedCount of ${steps.length} completed',
                              style: TextStyle(
                                color: darkGreen,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 17),

                      // Progress bar
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 13,
                                backgroundColor: const Color(0xFFDDE3D3),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  mutedGreen,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${(progress * 100).round()}%',
                            style: TextStyle(
                              color: darkGreen,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 23),

                      // Micro-step list
                      ...List.generate(steps.length, (index) {
                        final isDone = completedSteps.contains(index);

                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: sage,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Checkbox(
                                value: isDone,
                                activeColor: mutedGreen,
                                checkColor: Colors.white,
                                shape: const CircleBorder(),
                                onChanged: (value) =>
                                    toggleStep(index, value),
                              ),
                              Expanded(
                                child: Text(
                                  steps[index],
                                  style: TextStyle(
                                    color: darkGreen,
                                    fontSize: 14,
                                    decoration: isDone
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    decorationColor: darkGreen,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Edit step',
                                onPressed: () =>
                                    showStepDialog(index: index),
                                icon: Icon(
                                  Icons.edit_outlined,
                                  color: darkGreen,
                                  size: 20,
                                ),
                              ),
                              IconButton(
                                tooltip: 'Delete step',
                                onPressed: () {
                                  setState(() {
                                    steps.removeAt(index);
                                    completedSteps.remove(index);

                                    final updated = completedSteps
                                        .map((i) => i > index ? i - 1 : i)
                                        .toSet();

                                    completedSteps
                                      ..clear()
                                      ..addAll(updated);
                                  });
                                },
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: mutedGreen,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      const SizedBox(height: 13),

                      // Add step button
                      SizedBox(
                        height: 58,
                        child: ElevatedButton.icon(
                          onPressed: () => showStepDialog(),
                          icon: const Icon(Icons.add, size: 25),
                          label: const Text(
                            'Add a Micro-Step',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF416D49),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(35),
                            ),
                            elevation: 0,
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Footer
                      Column(
                        children: [
                          Icon(
                            Icons.spa,
                            color: mutedGreen,
                            size: 28,
                          ),
                          const SizedBox(height: 7),
                          Text(
                            'Small steps. Real progress.  ♡',
                            style: TextStyle(
                              color: darkGreen,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
