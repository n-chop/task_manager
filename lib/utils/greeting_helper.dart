import 'dart:math';

class GreetingHelper {
  static final _random = Random();

  static final String greeting = _pickGreeting();
  static final String subtitle = _pickSubtitle();

  static String _pickGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      const greetings = [
        "🌞 Good morning!",
        "☀️ Rise and shine!",
        "🌼 Ready for today?",
        "🌅 Wishing you a productive day!",
      ];

      return greetings[_random.nextInt(greetings.length)];
    }

    if (hour >= 12 && hour < 18) {
      const greetings = [
        "☀️ Good afternoon!",
        "👋 Welcome back!",
        "🌿 Hope your day's going well!",
        "✨ Time to get things done!",
      ];

      return greetings[_random.nextInt(greetings.length)];
    }

    if (hour >= 18 && hour < 23) {
      const greetings = [
        "🌙 Good evening!",
        "✨ Finish strong!",
        "🌆 Hope you had a great day!",
        "🌜Let's wrap today up!",
      ];

      return greetings[_random.nextInt(greetings.length)];
    }

    const greetings = [
      "🌚 Still awake?",
      "🌙 Burning the midnight oil?",
      "☕ Working late again?",
      "💤 Don't stay up too long!",
    ];

    return greetings[_random.nextInt(greetings.length)];
  }

  static String _pickSubtitle() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      const subtitles = [
        "Let's make today count.",
        "One task at a time.",
        "You've got this.",
        "A fresh start begins now.",
      ];

      return subtitles[_random.nextInt(subtitles.length)];
    }

    if (hour >= 12 && hour < 18) {
      const subtitles = [
        "Keep the momentum going.",
        "Small progress is still progress.",
        "Let's get a few more things done.",
        "You're doing great so far.",
      ];

      return subtitles[_random.nextInt(subtitles.length)];
    }

    if (hour >= 18 && hour < 23) {
      const subtitles = [
        "Finish the day strong.",
        "Every completed task counts.",
        "Almost there.",
        "End today with a win.",
      ];

      return subtitles[_random.nextInt(subtitles.length)];
    }

    const subtitles = [
      "Don't forget to get some sleep 💙",
      "Rest is productive too.",
      "Tomorrow is another chance.",
      "Take care of yourself.",
    ];

    return subtitles[_random.nextInt(subtitles.length)];
  }
}