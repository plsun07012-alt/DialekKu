class LearningCategory {
  final String id;
  final String name;
  final String emoji;
  final int levelRequired; // 1 = unlocked first, 2 = unlock after level 1, etc.
  final String description;

  LearningCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.levelRequired,
    required this.description,
  });

  static List<LearningCategory> all() {
    return [
      LearningCategory(
        id: 'greetings',
        name: 'Greetings',
        emoji: '👋',
        levelRequired: 1,
        description: 'Basic greetings and introductions',
      ),
      LearningCategory(
        id: 'manners',
        name: 'Manners',
        emoji: '🙇',
        levelRequired: 2,
        description: 'Social etiquette and polite expressions',
      ),
      LearningCategory(
        id: 'dining phrases',
        name: 'Dining Phrases',
        emoji: '🍽️',
        levelRequired: 3,
        description: 'Phrases for eating',
     
      ),
    ];
  }

  static LearningCategory? getById(String id) {
    try {
      return all().firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  bool isUnlocked(int userLevel) => userLevel >= levelRequired;
}
