
class MicroStepGenerator {
  /// Generates five personalized micro-steps.
  ///
  /// Specific goal rules are checked first.
  /// Category rules are used if no specific rule matches.
  /// A generic fallback handles unrecognized goals.
  static List<String> generate({
    required String goalTitle,
    required String category,
  }) {
    final goal = goalTitle.trim();
    final text = _normalize(goal);
    final normalizedCategory = category.trim().toLowerCase();

    if (goal.isEmpty) {
      return _genericSteps('your goal');
    }

    // =====================================================
    // 1. STUDY, EXAMS AND EDUCATION
    // =====================================================

    if (_matches(text, [
      'exam', 'quiz', 'midterm', 'final exam',
      'test preparation', 'prepare for test',
      'prepare for my test', 'study for',
    ])) {
      return [
        'List all the topics included in $goal.',
        'Gather your lecture slides, notes and study materials.',
        'Choose one important topic and revise it.',
        'Solve practice questions and check your answers.',
        'Review difficult topics and make a final revision list.',
      ];
    }

    if (_matches(text, [
      'assignment', 'homework', 'coursework',
      'complete my project', 'finish my project',
      'write a report', 'research paper',
    ])) {
      return [
        'Read the instructions and identify the requirements for $goal.',
        'Divide the work into smaller sections.',
        'Collect the information and resources you need.',
        'Complete the first section of your work.',
        'Review your work against the requirements.',
      ];
    }

    if (_matches(text, [
      'programming', 'coding', 'code', 'software development',
      'build an app', 'develop an app', 'flutter app',
      'web development', 'learn python', 'learn java',
      'learn c++', 'learn dart',
    ])) {
      return [
        'Identify the main concepts or features needed for $goal.',
        'Set up your coding environment and required tools.',
        'Build a small working example of the first concept.',
        'Test your code and fix any errors.',
        'Review what you built and choose the next feature.',
      ];
    }

    if (_matches(text, [
      'learn a subject', 'learn mathematics', 'learn math',
      'learn statistics', 'learn physics', 'learn chemistry',
      'understand a subject', 'learn a topic',
    ])) {
      return [
        'List the main concepts you need to understand for $goal.',
        'Find a beginner-friendly explanation of the first concept.',
        'Study one concept and write a short summary.',
        'Solve a few questions to check your understanding.',
        'Identify confusing concepts and revise them.',
      ];
    }

    if (_matches(text, [
      'presentation', 'present my project',
      'prepare slides', 'make slides',
      'public presentation',
    ])) {
      return [
        'Decide the main message of your presentation.',
        'Organize your content into a clear outline.',
        'Prepare slides for the first few sections.',
        'Practice explaining your main points aloud.',
        'Review your slides and rehearse the presentation.',
      ];
    }

    if (_matches(text, [
      'learn a language', 'learning a language',
      'speak english', 'improve my english',
      'learn english', 'learn arabic', 'learn french',
      'learn spanish', 'language learning',
    ])) {
      return [
        'Choose a small language topic to practice for $goal.',
        'Learn five useful words or expressions.',
        'Practice making simple sentences.',
        'Listen to a short conversation in the language.',
        'Review the words and practice speaking aloud.',
      ];
    }

    if (_matches(text, [
      'read a book', 'finish reading',
      'reading habit', 'read more books',
    ])) {
      return [
        'Choose the book and decide how much you want to read.',
        'Find a comfortable place to read.',
        'Read a small section or a few pages.',
        'Write down one interesting idea from the reading.',
        'Decide when you will continue reading.',
      ];
    }

    if (_matches(text, [
      'learn', 'study', 'understand', 'revise',
      'revision', 'memorize', 'practice questions',
    ]) &&
        normalizedCategory == 'study') {
      return [
        'Identify the first topic you need to work on for $goal.',
        'Gather the relevant learning materials.',
        'Study one small section carefully.',
        'Practice what you have learned.',
        'Review your understanding and note any questions.',
      ];
    }

    // =====================================================
    // 2. HEALTH AND WELLNESS
    // =====================================================

    if (_matches(text, [
      'mental health', 'mental wellness',
      'emotional health', 'manage stress',
      'reduce stress', 'feeling overwhelmed',
      'overthinking', 'feel less anxious',
      'emotional wellbeing',
    ])) {
      return [
        'Identify one situation or thought affecting your wellbeing.',
        'Write down how you have been feeling without judging yourself.',
        'Choose a gentle activity that helps you feel calm.',
        'Set aside a few minutes for that activity.',
        'Reflect on what helped and consider your next small step.',
      ];
    }

    if (_matches(text, [
      'exercise', 'workout', 'fitness',
      'get fit', 'physical activity',
      'start exercising', 'build muscle',
      'strength training',
    ])) {
      return [
        'Choose an exercise activity suitable for your current fitness level.',
        'Prepare comfortable clothes and the equipment you need.',
        'Start with a short and manageable exercise session.',
        'Allow time for recovery and notice how your body feels.',
        'Record your activity and plan your next session.',
      ];
    }

    if (_matches(text, [
      'lose weight', 'weight loss',
      'healthy weight', 'manage my weight',
    ])) {
      return [
        'Identify a realistic and healthy goal to discuss or plan.',
        'Review your current eating and activity routines.',
        'Choose one balanced meal or activity habit to improve.',
        'Plan a manageable activity that suits your abilities.',
        'Review your habits and focus on sustainable progress.',
      ];
    }

    if (_matches(text, [
      'sleep', 'sleep schedule', 'sleep better',
      'sleep routine', 'wake up early',
      'go to bed early', 'fix my sleep',
    ])) {
      return [
        'Choose a consistent bedtime and wake-up time.',
        'Prepare a comfortable and relaxing sleep environment.',
        'Reduce stimulating activities before bedtime.',
        'Follow a short wind-down routine.',
        'Record your sleep and adjust your routine gradually.',
      ];
    }

    if (_matches(text, [
      'eat healthy', 'healthy eating', 'nutrition',
      'balanced diet', 'meal planning',
      'cook healthy meals', 'improve my diet',
    ])) {
      return [
        'Review your usual meals and identify one improvement.',
        'Choose a few balanced meal ideas.',
        'Prepare a simple shopping or meal plan.',
        'Prepare one balanced meal.',
        'Review your meal routine and plan the next meal.',
      ];
    }

    if (_matches(text, [
      'drink water', 'hydration', 'drink more water',
      'stay hydrated',
    ])) {
      return [
        'Set a realistic daily hydration reminder.',
        'Keep a water bottle somewhere accessible.',
        'Drink water regularly throughout your day.',
        'Notice when you tend to forget to drink water.',
        'Review your routine and adjust reminders if needed.',
      ];
    }

    if (_matches(text, [
      'meditate', 'meditation', 'mindfulness',
      'breathing exercises', 'practice mindfulness',
    ])) {
      return [
        'Choose a quiet and comfortable place.',
        'Select a short guided meditation or breathing exercise.',
        'Set aside a few minutes to practice.',
        'Notice your thoughts without trying to judge them.',
        'Reflect on the experience and decide when to practice again.',
      ];
    }

    // =====================================================
    // 3. PRODUCTIVITY AND ORGANIZATION
    // =====================================================

    if (_matches(text, [
      'time management', 'manage my time',
      'stop procrastinating', 'procrastination',
      'be more productive', 'focus better',
      'improve my focus',
    ])) {
      return [
        'Write down the tasks currently taking up your attention.',
        'Choose the most important task for today.',
        'Break that task into a small first action.',
        'Work on it for a short focused session.',
        'Review your progress and plan the next session.',
      ];
    }

    if (_matches(text, [
      'organize my room', 'clean my room',
      'clean my house', 'organize my house',
      'declutter', 'organize my desk',
      'clean my workspace',
    ])) {
      return [
        'Choose one small area to organize first.',
        'Gather the cleaning or organizing supplies you need.',
        'Remove items that do not belong in that area.',
        'Put the remaining items in their proper places.',
        'Review the area and choose the next place to organize.',
      ];
    }

    if (_matches(text, [
      'plan my week', 'weekly planning',
      'organize my schedule', 'daily planning',
      'plan my day', 'make a timetable',
    ])) {
      return [
        'List your important tasks and upcoming commitments.',
        'Identify deadlines and fixed appointments.',
        'Choose priorities for the week or day.',
        'Assign realistic time slots to your tasks.',
        'Review your schedule and make adjustments.',
      ];
    }

    if (_matches(text, [
      'manage deadlines', 'meet deadlines',
      'finish tasks on time', 'complete tasks',
      'get things done',
    ])) {
      return [
        'List the tasks and their deadlines.',
        'Identify which task needs attention first.',
        'Break the first task into smaller actions.',
        'Complete one action and record your progress.',
        'Review remaining tasks and update your priorities.',
      ];
    }

    // =====================================================
    // 4. LIFESTYLE AND DAILY ROUTINES
    // =====================================================

    if (_matches(text, [
      'morning routine', 'better morning',
      'start my day', 'productive morning',
    ])) {
      return [
        'Choose a realistic time to wake up.',
        'Prepare what you need for the morning.',
        'Choose one simple activity to do after waking up.',
        'Try following your morning routine once.',
        'Review what worked and adjust your routine.',
      ];
    }

    if (_matches(text, [
      'night routine', 'evening routine',
      'bedtime routine', 'relax at night',
    ])) {
      return [
        'Choose a time to begin winding down.',
        'Prepare your clothes and essentials for tomorrow.',
        'Reduce distractions and stimulating activities.',
        'Choose a relaxing activity before bed.',
        'Review your evening routine and adjust it if needed.',
      ];
    }

    if (_matches(text, [
      'build a habit', 'develop a habit',
      'new habit', 'daily habit',
      'habit building', 'be consistent',
    ])) {
      return [
        'Choose one small habit related to $goal.',
        'Decide when and where you will practice it.',
        'Prepare anything that will make the habit easier.',
        'Practice the habit once today.',
        'Record your progress and plan your next practice.',
      ];
    }

    if (_matches(text, [
      'learn cooking', 'learn to cook',
      'cook a meal', 'improve cooking',
      'meal preparation',
    ])) {
      return [
        'Choose a simple recipe to try.',
        'Check which ingredients and utensils you need.',
        'Prepare the ingredients.',
        'Follow the first steps of the recipe.',
        'Finish preparing the meal and review what you learned.',
      ];
    }

    // =====================================================
    // 5. PERSONAL GROWTH
    // =====================================================

    if (_matches(text, [
      'confidence', 'be more confident',
      'self confidence', 'believe in myself',
    ])) {
      return [
        'Identify one situation where you want to feel more confident.',
        'Write down one strength or skill you already have.',
        'Choose a small action outside your comfort zone.',
        'Practice that action in a manageable situation.',
        'Reflect on what went well and what you learned.',
      ];
    }

    if (_matches(text, [
      'communication skills', 'communicate better',
      'improve communication', 'conversation skills',
    ])) {
      return [
        'Identify one communication skill you want to improve.',
        'Learn one technique for communicating clearly.',
        'Practice expressing an idea in a few sentences.',
        'Try using the skill in a real conversation.',
        'Reflect on the experience and identify one improvement.',
      ];
    }

    if (_matches(text, [
      'public speaking', 'speak in public',
      'presentation skills', 'overcome stage fear',
    ])) {
      return [
        'Choose a short topic to speak about.',
        'Write down three main points.',
        'Practice speaking aloud on your own.',
        'Record yourself or practice with someone you trust.',
        'Review your delivery and practice once more.',
      ];
    }

    if (_matches(text, [
      'learn a skill', 'learning a skill',
      'develop a skill', 'master a skill',
      'learn something new',
    ])) {
      return [
        'Identify the basic skills needed for $goal.',
        'Find a beginner-friendly learning resource.',
        'Practice one basic concept.',
        'Complete a small exercise using that concept.',
        'Review your progress and choose the next skill to practice.',
      ];
    }

    if (_matches(text, [
      'career', 'find a job', 'get a job',
      'job search', 'apply for jobs',
      'prepare for interview', 'job interview',
    ])) {
      return [
        'Identify the type of role or opportunity you want.',
        'Review the skills and requirements for that role.',
        'Update your CV or professional profile.',
        'Find one suitable opportunity and prepare an application.',
        'Review your application and plan your next step.',
      ];
    }

    if (_matches(text, [
      'budget', 'save money', 'saving money',
      'manage finances', 'personal finance',
      'track expenses',
    ])) {
      return [
        'List your regular income and expenses.',
        'Identify one spending category to review.',
        'Set a realistic savings or spending target.',
        'Record your expenses for the day.',
        'Review your budget and make adjustments.',
      ];
    }

    if (_matches(text, [
      'plan a trip', 'travel planning',
      'organize a trip', 'plan my vacation',
      'plan a holiday',
    ])) {
      return [
        'Choose your destination and approximate travel dates.',
        'Research transport and accommodation options.',
        'Estimate your travel budget.',
        'List the activities and places you want to visit.',
        'Review your itinerary and prepare your essentials.',
      ];
    }

    // =====================================================
    // 6. CATEGORY-BASED FALLBACKS
    // =====================================================

    switch (normalizedCategory) {
      case 'study':
        return [
          'Identify the first topic or skill you need to work on for $goal.',
          'Gather the relevant learning materials.',
          'Study or practice one small section.',
          'Try a short exercise to check your understanding.',
          'Review your progress and choose what to learn next.',
        ];

      case 'health':
        return [
          'Identify one realistic and manageable action for $goal.',
          'Prepare anything you need to get started.',
          'Try the action at a comfortable pace.',
          'Make time to practice it again when suitable.',
          'Review your experience and plan your next step.',
        ];

      case 'productivity':
        return [
          'Define what you want to accomplish through $goal.',
          'List the smaller tasks involved.',
          'Prepare your workspace and resources.',
          'Complete the easiest useful first task.',
          'Review your progress and choose the next priority.',
        ];

      case 'lifestyle':
        return [
          'Identify one small lifestyle change related to $goal.',
          'Decide when and where to practice it.',
          'Prepare your environment.',
          'Try the change once today.',
          'Review your experience and plan another attempt.',
        ];

      case 'personal growth':
        return [
          'Identify what you want to improve through $goal.',
          'Choose one area to focus on first.',
          'Find a useful resource or example.',
          'Practice one small action.',
          'Reflect on what you learned and choose your next step.',
        ];

      default:
        return _genericSteps(goal);
    }
  }

  // =====================================================
  // GENERIC FALLBACK
  // =====================================================

  static List<String> _genericSteps(String goal) {
    return [
      'Define what successfully completing $goal would look like.',
      'Identify the resources, information or materials you need.',
      'Break the goal into smaller manageable actions.',
      'Complete the easiest useful first action.',
      'Review your progress and decide on your next action.',
    ];
  }

  // =====================================================
  // HELPER FUNCTIONS
  // =====================================================

  static String _normalize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  static bool _matches(String text, List<String> keywords) {
    return keywords.any((keyword) {
      final normalizedKeyword = _normalize(keyword);

      return (' $text ').contains(' $normalizedKeyword ');
    });
  }
}
