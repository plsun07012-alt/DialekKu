class Dialect {
  final String id;
  final String name;
  final String nativeName;
  final String region;
  final String icon;

  Dialect({
    required this.id,
    required this.name,
    required this.nativeName,
    required this.region,
    required this.icon,
  });

  static List<Dialect> all() {
    return [
      // Chinese Dialects
      Dialect(
        id: 'hokkien',
        name: 'Hokkien',
        nativeName: '闽南语',
        region: 'Penang(North), Selangor(Klang), Melaka, Johor(South) and Sarawak(Kuching)',
        icon: '🏮',
      ),
      Dialect(
        id: 'cantonese',
        name: 'Cantonese',
        nativeName: '粤语',
        region: 'Kuala Lumpur, Selongar(Klang Valley) and Perak(Ipoh)',
        icon: '🏮',
      ),
      Dialect(
        id: 'foochow',
        name: 'Foochow',
        nativeName: '福州话',
        region: 'Sarawak(Sibu), Perak(Sitiawan) and Johor(Yong Peng)',
        icon: '🏮',
      ),
      Dialect(
        id: 'hainanese',
        name: 'Hainanese',
        nativeName: '海南话',
        region: 'Melaka, Penang and Terengganu',
        icon: '🏮',
      ),
      Dialect(
        id: 'hakka',
        name: 'Hakka',
        nativeName: '客语',
        region: 'Sabah(Kota Kinabalu, Tawau), Sarawak(Kuching, Miri), Johor (Kulai) and Perak',
        icon: '🏮',
      ),
      // Malay Dialects
      Dialect(
        id: 'logat_selangor',
        name: 'Logat Selangor',
        nativeName: 'Logat Selangor',
        region: 'Selangor',
        icon: '🇲🇾',
      ),
      Dialect(
        id: 'loghat_negeri_sembilan',
        name: 'Loghat Negeri Sembilan',
        nativeName: 'Loghat Negeri Sembilan',
        region: 'Negeri Sembilan',
        icon: '🇲🇾',
      ),
      // Sarawak Dialects
      Dialect(
        id: 'bahasa_sarawak',
        name: 'Bahasa Sarawak',
        nativeName: 'Bahasa Sarawak',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'bilak_sedik',
        name: 'Bilak Sedik',
        nativeName: 'Bilak Sedik',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'kayan',
        name: 'Kayan',
        nativeName: 'Kayan',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'kelabit',
        name: 'Kelabit',
        nativeName: 'Kelabit',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'kenyah',
        name: 'Kenyah',
        nativeName: 'Kenyah',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'loghat_iban',
        name: 'Loghat Iban',
        nativeName: 'Loghat Iban',
        region: 'Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'lun_bawang',
        name: 'Lun Bawang',
        nativeName: 'Lun Bawang',
        region: ' Sarawak',
        icon: '🌾',
      ),
      Dialect(
        id: 'melanau',
        name: 'Melanau',
        nativeName: 'Melanau',
        region: 'Sarawak',
        icon: '🌾',
      ),
      // Tamil
      Dialect(
        id: 'tamil',
        name: 'Tamil',
        nativeName: 'தமிழ்',
        region: 'Selangor, Johor, Perak and Penang',
        icon: '🪔',
      ),
      // Sabah Dialects
      Dialect(
        id: 'dusun',
        name: 'Dusun',
        nativeName: 'Dusun',
        region: 'Sabah',
        icon: '🗻',
      ),
    ];
  }
}
