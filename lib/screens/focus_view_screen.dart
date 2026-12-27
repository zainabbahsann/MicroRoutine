
import 'dart:async';
import 'package:flutter/material.dart';

class FocusViewScreen extends StatefulWidget {
  const FocusViewScreen({super.key});

  @override
  State<FocusViewScreen> createState() => _FocusViewScreenState();
}

class _FocusViewScreenState extends State<FocusViewScreen> {
  static const Color deepGreen = Color(0xFF245C45);
  static const Color background = Color(0xFFF7F7EF);
  static const Color sage = Color(0xFFE4EBDD);
  static const Color mutedGreen = Color(0xFF78977D);

  Timer? _timer;

  int focusMinutes = 25;
  int breakMinutes = 5;
  int remainingSeconds = 25 * 60;
  int completedSessions = 0;

  bool isRunning = false;
  bool isBreak = false;

  final int totalSessions = 4;

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  double get timerProgress {
    final totalSeconds =
        (isBreak ? breakMinutes : focusMinutes) * 60;

    if (totalSeconds == 0) return 0;

    return 1 - (remainingSeconds / totalSeconds);
  }

  void startTimer() {
    if (isRunning) return;

    setState(() {
      isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        _finishSession();
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();

    setState(() {
      isRunning = false;
    });
  }

  void resetTimer() {
    _timer?.cancel();

    setState(() {
      isRunning = false;
      remainingSeconds =
          (isBreak ? breakMinutes : focusMinutes) * 60;
    });
  }

  void _finishSession() {
    _timer?.cancel();

    setState(() {
      isRunning = false;

      if (!isBreak) {
        completedSessions++;
        isBreak = true;
        remainingSeconds = breakMinutes * 60;
      } else {
        isBreak = false;
        remainingSeconds = focusMinutes * 60;
      }
    });

    _showFinishedMessage();
  }

  void _showFinishedMessage() {
    final message = isBreak
        ? 'Break complete! Ready to focus again?'
        : 'Focus session complete! Time for a break.';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: deepGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void changeMode(bool breakMode) {
    _timer?.cancel();

    setState(() {
      isRunning = false;
      isBreak = breakMode;
      remainingSeconds =
          (breakMode ? breakMinutes : focusMinutes) * 60;
    });
  }

  void changeDuration(int minutes) {
    _timer?.cancel();

    setState(() {
      isRunning = false;

      if (isBreak) {
        breakMinutes = minutes;
      } else {
        focusMinutes = minutes;
      }

      remainingSeconds = minutes * 60;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildGoalCard(),
                    const SizedBox(height: 35),
                    _buildTimer(),
                    const SizedBox(height: 28),
                    _buildControls(),
                    const SizedBox(height: 28),
                    _buildModeSelector(),
                    const SizedBox(height: 30),
                    _buildProgressCard(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 20, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new),
            color: deepGreen,
          ),
          const Expanded(
            child: Text(
              'Focus Time',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: deepGreen,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Your session history will appear here.'),
                ),
              );
            },
            icon: const Icon(Icons.history),
            color: deepGreen,
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: sage,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.spa_outlined,
              color: deepGreen,
              size: 27,
            ),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CURRENT GOAL',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.2,
                    color: mutedGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Complete my daily tasks',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: deepGreen,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'One step at a time 🌱',
                  style: TextStyle(
                    fontSize: 12,
                    color: mutedGreen,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.edit_outlined,
            color: deepGreen,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildTimer() {
    return Column(
      children: [
        Text(
          isBreak ? 'TAKE A BREATHER' : 'TIME TO FOCUS',
          style: const TextStyle(
            color: mutedGreen,
            fontSize: 13,
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 22),
        SizedBox(
          width: 255,
          height: 255,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 255,
                height: 255,
                child: CircularProgressIndicator(
                  value: timerProgress,
                  strokeWidth: 10,
                  backgroundColor: sage,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    deepGreen,
                  ),
                  strokeCap: StrokeCap.round,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isBreak
                        ? Icons.coffee_outlined
                        : Icons.spa_outlined,
                    color: mutedGreen,
                    size: 31,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    formattedTime,
                    style: const TextStyle(
                      fontSize: 53,
                      fontWeight: FontWeight.w600,
                      color: deepGreen,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    isRunning ? 'You are doing great' : 'You’ve got this!',
                    style: const TextStyle(
                      fontSize: 13,
                      color: mutedGreen,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _roundButton(
          icon: Icons.refresh,
          onPressed: resetTimer,
          backgroundColor: sage,
          iconColor: deepGreen,
        ),
        const SizedBox(width: 22),
        SizedBox(
          width: 155,
          height: 58,
          child: ElevatedButton.icon(
            onPressed: isRunning ? pauseTimer : startTimer,
            icon: Icon(
              isRunning ? Icons.pause : Icons.play_arrow,
              size: 25,
            ),
            label: Text(
              isRunning ? 'Pause' : 'Start',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: deepGreen,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
        const SizedBox(width: 22),
        _roundButton(
          icon: Icons.skip_next,
          onPressed: () {
            _timer?.cancel();

            setState(() {
              isRunning = false;
              isBreak = !isBreak;
              remainingSeconds =
                  (isBreak ? breakMinutes : focusMinutes) * 60;
            });
          },
          backgroundColor: sage,
          iconColor: deepGreen,
        ),
      ],
    );
  }

  Widget _roundButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required Color iconColor,
  }) {
    return Material(
      color: backgroundColor,
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: iconColor),
        iconSize: 25,
        padding: const EdgeInsets.all(15),
      ),
    );
  }

  Widget _buildModeSelector() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: sage,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: _modeButton(
              label: 'Focus',
              selected: !isBreak,
              onTap: () => changeMode(false),
            ),
          ),
          Expanded(
            child: _modeButton(
              label: 'Break',
              selected: isBreak,
              onTap: () => changeMode(true),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeButton({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? deepGreen : mutedGreen,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: sage),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Session Progress',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: deepGreen,
                ),
              ),
              Text(
                '$completedSessions / $totalSessions',
                style: const TextStyle(
                  color: mutedGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: List.generate(totalSessions, (index) {
              final isCompleted = index < completedSessions;

              return Expanded(
                child: Container(
                  height: 9,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    color: isCompleted ? deepGreen : sage,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 13),
          Text(
            completedSessions == totalSessions
                ? 'Amazing! You completed all your sessions.'
                : 'Keep going. Every little step counts 🌿',
            style: const TextStyle(
              fontSize: 12,
              color: mutedGreen,
            ),
          ),
        ],
      ),
    );
  }
}
