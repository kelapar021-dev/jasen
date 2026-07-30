class FuzzyModel {
  final int id;
  final String nim;
  final String namaMahasiswa;
  final String namaMatkul;
  final String kodeMk;
  final String kehadiran;
  final String nilaiTugas;
  final String keaktifanDiskusi;
  final String skorFuzzy;
  final String keterangan;

  FuzzyModel({
    required this.id,
    required this.nim,
    required this.namaMahasiswa,
    required this.namaMatkul,
    required this.kodeMk,
    required this.kehadiran,
    required this.nilaiTugas,
    required this.keaktifanDiskusi,
    required this.skorFuzzy,
    required this.keterangan,
  });

  factory FuzzyModel.fromJson(Map<String, dynamic> json) {
    return FuzzyModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      kodeMk: json['kode_mk'] ?? '',
      kehadiran: json['kehadiran']?.toString() ?? '',
      nilaiTugas: json['nilai_tugas']?.toString() ?? '',
      keaktifanDiskusi: json['keaktifan_diskusi']?.toString() ?? '',
      skorFuzzy: json['skor_fuzzy']?.toString() ?? '',
      keterangan: json['keterangan'] ?? '',
    );
  }
}
