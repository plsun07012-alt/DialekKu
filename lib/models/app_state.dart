import 'package:flutter/material.dart';
import '../models/dialect.dart';
import '../models/lesson.dart';
import '../models/user_stats.dart';

class AppState extends ChangeNotifier {
  UserStats userStats = UserStats.initial();
  
  // New flow tracking
  String? selectedOriginId;
  String? selectedDialectId;
  String? selectedCategoryId;
  String? currentPhraseId;
  int currentPhraseIndex = 0;
  
  // Legacy (for future multi-dialect support)
  List<Dialect> selectedDialects = [];
  List<Lesson> lessons = [];

  AppState() {
    // Initialize with empty state
  }

  // NEW FLOW: Origin selection
  void selectOrigin(String originId) {
    selectedOriginId = originId;
    selectedDialectId = null;
    selectedCategoryId = null;
    notifyListeners();
  }

  // NEW FLOW: Dialect selection (after origin)
  void selectDialect(String dialectId) {
    selectedDialectId = dialectId;
    selectedCategoryId = null;
    notifyListeners();
  }

  // NEW FLOW: Category selection (after dialect)
  void selectCategory(String categoryId) {
    selectedCategoryId = categoryId;
    currentPhraseIndex = 0;
    notifyListeners();
  }

  // NEW FLOW: Move to next phrase in category
  void nextPhrase() {
    currentPhraseIndex++;
    notifyListeners();
  }

  // NEW FLOW: Complete category and unlock next
  void completeCategory(String categoryId, int pointsEarned) {
    // Update user stats
    userStats = UserStats(
      totalPoints: userStats.totalPoints + pointsEarned,
      level: calculateLevel(userStats.totalPoints + pointsEarned),
      earnedBadges: userStats.earnedBadges,
      dialectProgress: userStats.dialectProgress,
    );
    
    // Reset for next category selection
    selectedCategoryId = null;
    currentPhraseIndex = 0;
    notifyListeners();
  }

  void addPoints(int points) {
    userStats = UserStats(
      totalPoints: userStats.totalPoints + points,
      level: calculateLevel(userStats.totalPoints + points),
      earnedBadges: userStats.earnedBadges,
      dialectProgress: userStats.dialectProgress,
    );
    notifyListeners();
  }

  void completedLesson(String dialectId, int points) {
    final progress = userStats.dialectProgress;
    progress[dialectId] = (progress[dialectId] ?? 0) + 1;

    userStats = UserStats(
      totalPoints: userStats.totalPoints + points,
      level: calculateLevel(userStats.totalPoints + points),
      earnedBadges: userStats.earnedBadges,
      dialectProgress: progress,
    );
    notifyListeners();
  }

  void earnBadge(String badgeId) {
    if (!userStats.earnedBadges.contains(badgeId)) {
      final badges = [...userStats.earnedBadges, badgeId];
      userStats = UserStats(
        totalPoints: userStats.totalPoints,
        level: userStats.level,
        earnedBadges: badges,
        dialectProgress: userStats.dialectProgress,
      );
      notifyListeners();
    }
  }

  int calculateLevel(int points) {
    if (points < 50) return 1;
    if (points < 150) return 2;
    if (points < 300) return 3;
    if (points < 500) return 4;
    if (points < 750) return 5;
    return 5 + ((points - 750) ~/ 250);
  }

  // Legacy methods
  void selectDialectLegacy(Dialect dialect) {
    if (!selectedDialects.any((d) => d.id == dialect.id)) {
      selectedDialects.add(dialect);
      notifyListeners();
    }
  }

  void deselectDialect(String dialectId) {
    selectedDialects.removeWhere((d) => d.id == dialectId);
    notifyListeners();
  }

  void setCurrentDialect(String dialectId) {
    selectedDialectId = dialectId;
    notifyListeners();
  }

  void setCurrentCategory(String category) {
    selectedCategoryId = category;
    notifyListeners();
  }
}

