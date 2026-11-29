import 'package:flutter/material.dart';

import '../models/goal.dart';
import '../utils/app_colors.dart';


class _Step {
  final int id;
  String text;

  _Step(this.id, this.text);
}

class ReviewPlanScreen extends StatefulWidget {
  final Goal goal;

  const ReviewPlanScreen({super.key, required this.goal});

  @override
  State<ReviewPlanScreen> createState() => _ReviewPlanScreenState();
}

class _ReviewPlanScreenState extends State<ReviewPlanScreen> {
  late String _title;
  late List<_Step> _steps;
  int _nextId = 0;

  @override
  void initState() {
    super.initState();
    _title = widget.goal.title;
    _steps = widget.goal.steps.map((s) => _Step(_nextId++, s)).toList();
  }

  Future<String?> _askText({
    required String title,
    required String hint,
    required String action,
    String initial = '',
  }) async {
    final controller = TextEditingController(text: initial);

    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.background,
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLines: null,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: Text(
              action,
              style: const TextStyle(
                color: kDeepGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (result == null || result.isEmpty) return null;
    return result;
  }

  Future<void> _editGoal() async {
    final text = await _askText(
      title: 'Edit Goal',
      hint: 'Enter your goal',
      action: 'Save',
      initial: _title,
    );
    if (text != null) setState(() => _title = text);
  }

  Future<void> _editStep(_Step step) async {
    final text = await _askText(
      title: 'Edit Step',
      hint: 'Describe one small step',
      action: 'Save',
      initial: step.text,
    );
    if (text != null) setState(() => step.text = text);
  }

  Future<void> _addStep() async {
    final text = await _askText(
      title: 'Add a Step',
      hint: 'Describe one small step',
      action: 'Add step',
    );
    if (text != null) {
      setState(() => _steps.add(_Step(_nextId++, text)));
    }
  }

  void _deleteStep(_Step step) {
    setState(() => _steps.remove(step));
  }

  void _finish({required bool startNow}) {
    final goal = Goal(
      title: _title,
      category: widget.goal.category,
      steps: _steps.map((s) => s.text).toList(),
    );

    Navigator.pop(context, goal.toTaskMap(expanded: startNow));
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              color: AppColors.textPrimary,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Review Your Plan',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF193B32),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Here’s your goal broken into simple, doable steps.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFDCE7D9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Goal.iconFor(widget.goal.category),
            size: 16,
            color: kDeepGreen,
          ),
          const SizedBox(width: 6),
          Text(
            widget.goal.category,
            style: const TextStyle(
              color: kDeepGreen,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _goalCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE7D9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              Goal.iconFor(widget.goal.category),
              size: 40,
              color: kDeepGreen,
            ),
          ),
          const SizedBox(width: 14),
          Container(width: 1, height: 70, color: AppColors.border),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR GOAL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                _categoryPill(),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: _editGoal,
            customBorder: const CircleBorder(),
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFDCE7D9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.edit_outlined,
                color: kDeepGreen,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepCard(int index) {
    final step = _steps[index];

    return Container(
      key: ValueKey(step.id),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.textPrimary, width: 1.8),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              step.text,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.edit_outlined, color: kDeepGreen),
            tooltip: 'Edit step',
            onPressed: () => _editStep(step),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.delete_outline, color: kDeepGreen),
            tooltip: 'Delete step',
            onPressed: () => _deleteStep(step),
          ),
          ReorderableDragStartListener(
            index: index,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Icon(
                Icons.drag_indicator,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = _steps.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LeafBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                children: [
                  _header(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _goalCard(),
                          const SizedBox(height: 26),
                          Row(
                            children: [
                              const Expanded(
                                child: Text(
                                  'Your Micro-Steps',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF193B32),
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDCE7D9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  count == 1 ? '1 step' : '$count steps',
                                  style: const TextStyle(
                                    color: kDeepGreen,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          if (_steps.isEmpty)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Text(
                                'No steps yet. Add at least one to start your plan.',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ReorderableListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            buildDefaultDragHandles: false,
                            itemCount: _steps.length,
                            onReorder: (oldIndex, newIndex) {
                              setState(() {
                                if (newIndex > oldIndex) newIndex -= 1;
                                final item = _steps.removeAt(oldIndex);
                                _steps.insert(newIndex, item);
                              });
                            },
                            itemBuilder: (context, index) => _stepCard(index),
                          ),
                          const SizedBox(height: 4),
                          OutlinedButton.icon(
                            onPressed: _addStep,
                            icon: const Icon(Icons.add, color: kDeepGreen),
                            label: const Text(
                              'Add Another Step',
                              style: TextStyle(
                                color: kDeepGreen,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFE3ECDF),
                              minimumSize: const Size(double.infinity, 54),
                              side: const BorderSide(
                                color: kDeepGreen,
                                width: 1.2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _steps.isEmpty
                              ? null
                              : () => _finish(startNow: true),
                          icon: const Icon(Icons.play_arrow_rounded, size: 30),
                          label: const Text(
                            'Start My Plan',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kDeepGreen,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: AppColors.border,
                            minimumSize: const Size(double.infinity, 58),
                            shape: const StadiumBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: _steps.isEmpty
                              ? null
                              : () => _finish(startNow: false),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(220, 46),
                            side: const BorderSide(
                              color: kDeepGreen,
                              width: 1.4,
                            ),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text(
                            'Save for Later',
                            style: TextStyle(
                              color: kDeepGreen,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}