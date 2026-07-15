class UserProgress {
  final String id;
  final String lessonId;
  final double accuracyScore; // 0-100
  final DateTime completedDate;
  final int pointsEarned;

  UserProgress({
    required this.id,
    required this.lessonId,
    required this.accuracyScore,
    required this.completedDate,
    required this.pointsEarned,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'lessonId': lessonId,
      'accuracyScore': accuracyScore,
      'completedDate': completedDate.toIso8601String(),
      'pointsEarned': pointsEarned,
    };
  }

  factory UserProgress.fromMap(Map<String, dynamic> map) {
    return UserProgress(
      id: map['id'],
      lessonId: map['lessonId'],
      accuracyScore: map['accuracyScore'],
      completedDate: DateTime.parse(map['completedDate']),
      pointsEarned: map['pointsEarned'],
    );
  }
}
