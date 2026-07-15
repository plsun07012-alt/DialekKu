class BadgeModel {
  final String id;
  final String name;
  final String description;
  final String icon;
  final String category; // 'milestone', 'accuracy', 'polyglot', etc.

  BadgeModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.category,
  });

  static List<BadgeModel> all() {
    return [
      BadgeModel(
        id: 'first_sounds',
        name: 'First Sounds 🌟',
        description: 'Complete your first 5 lessons',
        icon: '🌟',
        category: 'milestone',
      ),
      BadgeModel(
        id: 'perfect_streak',
        name: 'Perfect Streak 🎯',
        description: '10 correct pronunciations in a row',
        icon: '🎯',
        category: 'accuracy',
      ),
      BadgeModel(
        id: 'dialect_master',
        name: 'Dialect Master 🗣️',
        description: 'Complete all lessons in one dialect',
        icon: '🗣️',
        category: 'mastery',
      ),
      BadgeModel(
        id: 'polyglot',
        name: 'Polyglot 🌍',
        description: 'Learn 3+ dialects',
        icon: '🌍',
        category: 'polyglot',
      ),
      BadgeModel(
        id: 'rising_star',
        name: 'Rising Star 📈',
        description: 'Reach level 5',
        icon: '📈',
        category: 'milestone',
      ),
    ];
  }
}
