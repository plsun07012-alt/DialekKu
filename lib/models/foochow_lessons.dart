class FoochowPhrase {
  final String id;
  final String category; // 'greetings', 'time', 'numbers', etc.
  final String nativeScript; // 汝好
  final String nativePinyin; // Optional: romanization
  final String englishTranslation;
  final String audioAssetPath; // assets/audio/foochow/greetings_01.m4a
  final int difficulty; // 1-5

  FoochowPhrase({
    required this.id,
    required this.category,
    required this.nativeScript,
    required this.nativePinyin,
    required this.englishTranslation,
    required this.audioAssetPath,
    required this.difficulty,
  });
}

class FoochowLessons {
  static List<FoochowPhrase> getByCategory(String category) {
    final allLessons = _allLessons();
    return allLessons.where((p) => p.category == category).toList();
  }

  static int getTotalPhrasesByCategory(String category) {
    return getByCategory(category).length;
  }

  static List<FoochowPhrase> _allLessons() {
    return [
      // Greetings
      FoochowPhrase(
        id: 'foochow_greeting_01',
        category: 'greetings',
        nativeScript: '你好吗？',
        nativePinyin: 'Nv Eh Ho Meh?',
        englishTranslation: 'How are you?',
        audioAssetPath: 'assets/audio/foochowlessons/howareyoufoochow.mp3',
        difficulty: 1,
      ),
      FoochowPhrase(
        id: 'foochow_greeting_02',
        category: 'greetings',
        nativeScript: '早上好',
        nativePinyin: 'Zha Yi Ho',
        englishTranslation: 'Good Morning',
        audioAssetPath: 'assets/audio/foochowlessons/goodmorningfoochow.mp3',
        difficulty: 1,
      ),
      FoochowPhrase(
        id: 'foochow_greeting_03',
        category: 'greetings',
        nativeScript: '下午好',
        nativePinyin: 'A Lao Ho',
        englishTranslation: 'Good Afternoon',
        audioAssetPath: 'assets/audio/foochowlessons/goodafternoonfoochow.mp3',
        difficulty: 1,
      ),
      FoochowPhrase(
        id: 'foochow_greeting_04',
        category: 'greetings',
        nativeScript: '晚上好',
        nativePinyin: 'Ma Muo Ho',
        englishTranslation: 'Good Night',
        audioAssetPath: 'assets/audio/foochowlessons/goodnightfoochow.mp3',
        difficulty: 1,
      ),
      FoochowPhrase(
        id: 'foochow_greeting_05',
        category: 'greetings',
        nativeScript: '好久不见',
        nativePinyin: 'Jin Gu Long Mo Kang Nyian',
        englishTranslation: 'Long time no see',
        audioAssetPath: 'assets/audio/foochowlessons/longtimenoseefoochow.mp3',
        difficulty: 1,
      ),

      // Time
      FoochowPhrase(
        id: 'foochow_time_01',
        category: 'time',
        nativeScript: '早頭',
        nativePinyin: 'tsô theu',
        englishTranslation: 'Morning',
        audioAssetPath: 'assets/audio/foochow/time/01_morning.m4a',
        difficulty: 2,
      ),
      FoochowPhrase(
        id: 'foochow_time_02',
        category: 'time',
        nativeScript: '下晡',
        nativePinyin: 'ha bou',
        englishTranslation: 'Afternoon',
        audioAssetPath: 'assets/audio/foochow/time/02_afternoon.m4a',
        difficulty: 2,
      ),
      FoochowPhrase(
        id: 'foochow_time_03',
        category: 'time',
        nativeScript: '夜晡',
        nativePinyin: 'ia bou',
        englishTranslation: 'Evening',
        audioAssetPath: 'assets/audio/foochow/time/03_evening.m4a',
        difficulty: 2,
      ),

      // Numbers
      FoochowPhrase(
        id: 'foochow_number_01',
        category: 'numbers',
        nativeScript: '一',
        nativePinyin: 'it',
        englishTranslation: 'One',
        audioAssetPath: 'assets/audio/foochow/numbers/01_one.m4a',
        difficulty: 2,
      ),
      FoochowPhrase(
        id: 'foochow_number_02',
        category: 'numbers',
        nativeScript: '二',
        nativePinyin: 'nyi',
        englishTranslation: 'Two',
        audioAssetPath: 'assets/audio/foochow/numbers/02_two.m4a',
        difficulty: 2,
      ),
      FoochowPhrase(
        id: 'foochow_number_03',
        category: 'numbers',
        nativeScript: '三',
        nativePinyin: 'sann',
        englishTranslation: 'Three',
        audioAssetPath: 'assets/audio/foochow/numbers/03_three.m4a',
        difficulty: 2,
      ),

      // Food
      FoochowPhrase(
        id: 'foochow_food_01',
        category: 'food',
        nativeScript: '米飯',
        nativePinyin: 'mi huing',
        englishTranslation: 'Rice',
        audioAssetPath: 'assets/audio/foochow/food/01_rice.m4a',
        difficulty: 3,
      ),
      FoochowPhrase(
        id: 'foochow_food_02',
        category: 'food',
        nativeScript: '茶',
        nativePinyin: 'tshie',
        englishTranslation: 'Tea',
        audioAssetPath: 'assets/audio/foochow/food/02_tea.m4a',
        difficulty: 3,
      ),

      // Family
      FoochowPhrase(
        id: 'foochow_family_01',
        category: 'family',
        nativeScript: '父親',
        nativePinyin: 'huq tshienn',
        englishTranslation: 'Father',
        audioAssetPath: 'assets/audio/foochow/family/01_father.m4a',
        difficulty: 3,
      ),
      FoochowPhrase(
        id: 'foochow_family_02',
        category: 'family',
        nativeScript: '母親',
        nativePinyin: 'bou tshienn',
        englishTranslation: 'Mother',
        audioAssetPath: 'assets/audio/foochow/family/02_mother.m4a',
        difficulty: 3,
      ),
    ];
  }
}
