import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final int totalGoals;
  final int completedGoals;

  const ProfileScreen({
    super.key,
    required this.totalGoals,
    required this.completedGoals,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Color primaryColor = const Color(0xFF6F8F7B);
  final Color darkGreen = const Color(0xFF193B32);
  final Color cardColor = const Color(0xFFE8ECE4);
  final Color lightGreen = const Color(0xFFDDE5DA);
  final Color secondaryTextColor = const Color(0xFF78827B);
  final Color whiteColor = const Color(0xFFFFFFFF);

  bool notificationsOn = true;

  User? get user => FirebaseAuth.instance.currentUser;

  String get displayName {
    final name = user?.displayName;
    if (name != null && name.trim().isNotEmpty) return name;
    return 'MicroRoutine User';
  }

  double get completionRate => widget.totalGoals == 0
      ? 0
      : widget.completedGoals / widget.totalGoals;

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Future<void> editName() async {
    final controller = TextEditingController(text: user?.displayName ?? '');

    final newName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF8F7F0),
        title: Text('Edit Name',
            style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Enter your name',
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
            child: Text('Cancel', style: TextStyle(color: secondaryTextColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: whiteColor,
            ),
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (newName == null || newName.isEmpty) return;

    try {
      await user?.updateDisplayName(newName);
      await user?.reload();
      if (!mounted) return;
      setState(() {});
      showMessage('Name updated');
    } catch (e) {
      if (!mounted) return;
      showMessage('Could not update name');
    }
  }

  Future<void> resetPassword() async {
    final email = user?.email;
    if (email == null) {
      showMessage('No email found for this account');
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      if (!mounted) return;
      showMessage('Password reset email sent to $email');
    } catch (e) {
      if (!mounted) return;
      showMessage('Could not send reset email');
    }
  }

  Future<void> confirmLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF8F7F0),
        title: Text('Log out?',
            style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold)),
        content: Text(
          'You will need to sign in again to see your goals.',
          style: TextStyle(color: secondaryTextColor),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: secondaryTextColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: darkGreen,
              foregroundColor: whiteColor,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  Widget statCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: cardColor),
        ),
        child: Column(
          children: [
            Icon(icon, color: primaryColor, size: 26),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: secondaryTextColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title, style: TextStyle(color: darkGreen)),
      subtitle: subtitle == null
          ? null
          : Text(subtitle,
          style: TextStyle(color: secondaryTextColor, fontSize: 12)),
      trailing:
      trailing ?? Icon(Icons.chevron_right, color: secondaryTextColor),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final percent = (completionRate * 100).round();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: Column(
        children: [
          const SizedBox(height: 10),

          // Avatar
          CircleAvatar(
            radius: 48,
            backgroundColor: cardColor,
            child: Text(
              displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            displayName,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),

          if (user?.email != null) ...[
            const SizedBox(height: 4),
            Text(
              user!.email!,
              style: TextStyle(fontSize: 14, color: secondaryTextColor),
            ),
          ],

          const SizedBox(height: 26),

          // Stats
          Row(
            children: [
              statCard(Icons.flag_outlined, '${widget.totalGoals}', 'Total Goals'),
              const SizedBox(width: 10),
              statCard(Icons.check_circle_outline,
                  '${widget.completedGoals}', 'Completed'),
              const SizedBox(width: 10),
              statCard(Icons.trending_up, '$percent%', 'Success'),
            ],
          ),

          const SizedBox(height: 14),

          // Progress bar
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overall Progress',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: darkGreen,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: completionRate,
                    minHeight: 10,
                    backgroundColor: lightGreen,
                    valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.totalGoals == 0
                      ? 'Add your first goal to start tracking'
                      : '${widget.completedGoals} of ${widget.totalGoals} goals completed',
                  style: TextStyle(fontSize: 13, color: secondaryTextColor),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Account settings
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Account Settings',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: darkGreen,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cardColor),
            ),
            child: Column(
              children: [
                settingsTile(
                  icon: Icons.person_outline,
                  title: 'Edit Name',
                  subtitle: displayName,
                  onTap: editName,
                ),
                Divider(height: 1, color: cardColor),
                settingsTile(
                  icon: Icons.lock_outline,
                  title: 'Change Password',
                  subtitle: 'Send a reset link to your email',
                  onTap: resetPassword,
                ),
                Divider(height: 1, color: cardColor),
                settingsTile(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  trailing: Switch(
                    value: notificationsOn,
                    activeColor: primaryColor,
                    onChanged: (value) {
                      setState(() => notificationsOn = value);
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Logout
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
              onPressed: confirmLogout,
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }
}