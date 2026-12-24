
import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  static const Color background = Color(0xFFF8F7F0);
  static const Color darkGreen = Color(0xFF193B32);
  static const Color primaryGreen = Color(0xFF6F8F7B);
  static const Color cardColor = Color(0xFFE8ECE4);
  static const Color lightGreen = Color(0xFFDDE5DA);
  static const Color secondaryText = Color(0xFF78827B);

  int selectedTab = 0;

  // Temporary sample data for designing and testing the screen.
  final List<Map<String, dynamic>> sessions = [
    {
      'title': 'Study – Probability',
      'date': '22 Dec',
      'duration': 25,
      'break': 5,
      'completed': true,
    },
    {
      'title': 'Study – DSA',
      'date': '21 Dec',
      'duration': 25,
      'break': 5,
      'completed': true,
    },
    {
      'title': 'Assignment',
      'date': '20 Dec',
      'duration': 50,
      'break': 10,
      'completed': true,
    },
    {
      'title': 'Study – LA',
      'date': '19 Dec',
      'duration': 25,
      'break': 5,
      'completed': true,
    },
  ];

  final List<String> completedGoals = [
    'Complete Mathematics Assignment',
    'Revise Data Structures',
    'Prepare for Quiz',
  ];

  int get totalMinutes => sessions.fold(
    0,
        (sum, session) => sum + (session['duration'] as int),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'History',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
            ),

            const SizedBox(height: 25),

            _buildTabs(),

            const SizedBox(height: 25),

            if (selectedTab == 0) ...[
              if (sessions.isEmpty)
                _buildEmptyState()
              else ...[
                _buildWeeklySummary(),
                const SizedBox(height: 25),
                const Text(
                  'Recent Sessions',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 14),
                ...sessions.map(
                      (session) => _buildSessionCard(session),
                ),
              ],
            ] else ...[
              if (completedGoals.isEmpty)
                _buildEmptyState()
              else ...[
                const Text(
                  'Completed Goals',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 14),
                ...completedGoals.map(_buildGoalCard),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          _tabButton('Focus Sessions', 0),
          _tabButton('Goals', 1),
        ],
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    final selected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: selected ? darkGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : darkGreen,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeeklySummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This Week',
            style: TextStyle(
              color: darkGreen,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(
                Icons.bar_chart_rounded,
                color: primaryGreen,
                size: 35,
              ),
              const SizedBox(width: 10),
              Text(
                '${sessions.length}',
                style: const TextStyle(
                  color: darkGreen,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 5),
              const Text(
                'Sessions',
                style: TextStyle(color: darkGreen),
              ),
              const Spacer(),
              const Icon(
                Icons.access_time,
                color: darkGreen,
                size: 21,
              ),
              const SizedBox(width: 6),
              Text(
                '${totalMinutes ~/ 60} h ${totalMinutes % 60} min',
                style: const TextStyle(
                  color: darkGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSessionCard(Map<String, dynamic> session) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 7,
        ),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: lightGreen,
          child: const Icon(
            Icons.eco_outlined,
            color: darkGreen,
            size: 26,
          ),
        ),
        title: Text(
          session['title'],
          style: const TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${session['date']}  •  ${session['duration']} min',
            style: const TextStyle(
              color: secondaryText,
              fontSize: 13,
            ),
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: darkGreen,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SessionDetailsScreen(
                session: session,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalCard(String goal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(19),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: lightGreen,
          child: Icon(
            Icons.check_circle_outline,
            color: darkGreen,
          ),
        ),
        title: Text(
          goal,
          style: const TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: const Text(
          'Completed',
          style: TextStyle(color: secondaryText),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 65),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.assignment_turned_in_outlined,
              size: 85,
              color: primaryGreen.withValues(alpha: 0.8),
            ),
            const SizedBox(height: 22),
            const Text(
              'No sessions yet',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 9),
            const Text(
              'Start a focus session to see your\nhistory here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: secondaryText,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/// Screen shown when the user taps a focus session.
class SessionDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> session;

  const SessionDetailsScreen({
    super.key,
    required this.session,
  });

  static const Color background = Color(0xFFF8F7F0);
  static const Color darkGreen = Color(0xFF193B32);
  static const Color primaryGreen = Color(0xFF6F8F7B);
  static const Color cardColor = Color(0xFFE8ECE4);
  static const Color secondaryText = Color(0xFF78827B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        foregroundColor: darkGreen,
        title: const Text(
          'Session Details',
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 27,
                    backgroundColor: Color(0xFFDDE5DA),
                    child: Icon(
                      Icons.eco,
                      color: darkGreen,
                      size: 29,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      session['title'],
                      style: const TextStyle(
                        color: darkGreen,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Text(
              session['date'],
              style: const TextStyle(
                color: secondaryText,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _detailCard(
                    Icons.timer_outlined,
                    '${session['duration']} min',
                    'Focus Time',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _detailCard(
                    Icons.coffee_outlined,
                    '${session['break']} min',
                    'Break Time',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: primaryGreen,
                    size: 42,
                  ),
                  SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Session Result',
                        style: TextStyle(
                          color: darkGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Completed',
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailCard(
      IconData icon,
      String value,
      String label,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 23,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: primaryGreen, size: 32),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              color: darkGreen,
              fontWeight: FontWeight.bold,
              fontSize: 19,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: secondaryText,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
