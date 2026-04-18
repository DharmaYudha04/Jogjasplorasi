class AiService {
  AiService._();
  static final AiService instance = AiService._();

  Future<String> reply(String message) async {
    final text = message.toLowerCase();
    await Future<void>.delayed(const Duration(milliseconds: 700));

    if (text.contains('kuliner')) {
      return 'Kalau ingin kuliner hari ini, coba area Wijilan untuk gudeg, lalu lanjut kopi sore di sekitar Kotabaru atau Prawirotaman.';
    }
    if (text.contains('murah') || text.contains('hemat')) {
      return 'Untuk trip hemat di Jogja, saya sarankan Malioboro, Titik Nol, Alun-Alun Kidul, dan kuliner angkringan malam.';
    }
    if (text.contains('1 hari') || text.contains('sehari')) {
      return 'Itinerary 1 hari: pagi Keraton dan Taman Sari, siang gudeg, sore Malioboro, malam Alun-Alun Kidul.';
    }
    if (text.contains('budaya')) {
      return 'Wisata budaya terbaik hari ini: Keraton Yogyakarta, Taman Sari, dan Candi Prambanan bila Anda ingin pengalaman sejarah yang kuat.';
    }
    return 'Saya bisa bantu rekomendasi wisata, kuliner, itinerary hemat, dan hidden gems Jogja. Coba tanya: “hari ini enaknya ke mana?”';
  }
}
