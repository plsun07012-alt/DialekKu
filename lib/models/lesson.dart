class Lesson {
  final String id;
  final String dialectId;
  final String category;
  final String phraseNative;
  final String phraseEnglish;
  final String audioUrl;
  final int difficulty; // 1-5

  Lesson({
    required this.id,
    required this.dialectId,
    required this.category,
    required this.phraseNative,
    required this.phraseEnglish,
    required this.audioUrl,
    required this.difficulty,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'dialectId': dialectId,
      'category': category,
      'phraseNative': phraseNative,
      'phraseEnglish': phraseEnglish,
      'audioUrl': audioUrl,
      'difficulty': difficulty,
    };
  }

  factory Lesson.fromMap(Map<String, dynamic> map) {
    return Lesson(
      id: map['id'],
      dialectId: map['dialectId'],
      category: map['category'],
      phraseNative: map['phraseNative'],
      phraseEnglish: map['phraseEnglish'],
      audioUrl: map['audioUrl'],
      difficulty: map['difficulty'],
    );
  }
}
