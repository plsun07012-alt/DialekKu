class LanguageOrigin {
  final String id;
  final String name;
  final String imageAsset; // Path to image file
  final List<String> dialects; // dialect IDs

  LanguageOrigin({
    required this.id,
    required this.name,
    required this.imageAsset,
    required this.dialects,
  });

  static List<LanguageOrigin> all() {
    return [
      LanguageOrigin(
        id: 'chinese',
        name: 'Chinese',
        imageAsset: 'assets/images/language_origins/chinese.png',
        dialects: ['hokkien', 'cantonese', 'foochow', 'hainanese', 'hakka'],
      ),
      LanguageOrigin(
        id: 'malay',
        name: 'Malay',
        imageAsset: 'assets/images/language_origins/malay.png',
        dialects: ['logat_selangor', 'loghat_negeri_sembilan'],
      ),
      LanguageOrigin(
        id: 'indian',
        name: 'Indian',
        imageAsset: 'assets/images/language_origins/indian.png',
        dialects: ['tamil'],
      ),
      LanguageOrigin(
        id: 'bumiputera_sarawak',
        name: 'Bumiputera Sarawak',
        imageAsset: 'assets/images/language_origins/bumiputeraSarawak.png',
        dialects: [
          'bahasa_sarawak',
          'bilak_sedik',
          'kayan',
          'kelabit',
          'kenyah',
          'loghat_iban',
          'lun_bawang',
          'melanau',
        ],
      ),
      LanguageOrigin(
        id: 'bumiputera_sabah',
        name: 'Bumiputera Sabah',
        imageAsset: 'assets/images/language_origins/bumiputeraSabah.png',
        dialects: ['dusun'],
      ),
    ];
  }

  static LanguageOrigin? getById(String id) {
    try {
      return all().firstWhere((o) => o.id == id);
    } catch (e) {
      return null;
    }
  }
}
