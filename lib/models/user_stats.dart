class UserStats {
  final int totalPoints;
  final int level;
  final List<String> earnedBadges;
  final Map<String, int> dialectProgress; // dialectId -> lessonsCompleted

  UserStats({
    required this.totalPoints,
    required this.level,
    required this.earnedBadges,
    required this.dialectProgress,
  });

  factory UserStats.initial() {
    return UserStats(
      totalPoints: 0,
      level: 1,
      earnedBadges: [],
      dialectProgress: {},
    );
  }

  int get nextLevelPoints {
    return (level * 50);
  }

  int get pointsToNextLevel {
    final nextLevelThreshold = level * 50;
    return nextLevelThreshold - totalPoints;
  }

  double get levelProgress {
    final currentLevelStart = (level - 1) * 50;
    final nextLevelStart = level * 50;
    final progress = totalPoints - currentLevelStart;
    final range = nextLevelStart - currentLevelStart;
    return (progress / range).clamp(0.0, 1.0);
  }

  Map<String, dynamic> toMap() {
    return {
      'totalPoints': totalPoints,
      'level': level,
      'earnedBadges': earnedBadges.join(','),
      'dialectProgress': dialectProgress.entries
          .map((e) => '${e.key}:${e.value}')
          .join(';'),
    };
  }

  factory UserStats.fromMap(Map<String, dynamic> map) {
    return UserStats(
      totalPoints: map['totalPoints'] ?? 0,
      level: map['level'] ?? 1,
      earnedBadges: (map['earnedBadges'] as String?)
              ?.split(',')
              .where((b) => b.isNotEmpty)
              .toList() ??
          [],
      dialectProgress: Map.fromEntries(
        ((map['dialectProgress'] as String?)?.split(';') ?? [])
            .map((item) {
          final parts = item.split(':');
          return MapEntry(parts[0], int.parse(parts[1]));
        }),
      ),
    );
  }
}
