class RekapAbsensiModel {
  final int id;
  final String nim;
  final String namaMahasiswa;
  final String prodi;
  final String namaMatkul;
  final int sks;
  final String namaDosen;
  final String hari;
  final String jamMulai;
  final int totalHadir;
  final int totalIzin;
  final int totalSakit;
  final int totalAlpha;
  final double persentaseHadir;

  RekapAbsensiModel({
    required this.id,
    required this.nim,
    required this.namaMahasiswa,
    required this.prodi,
    required this.namaMatkul,
    required this.sks,
    required this.namaDosen,
    required this.hari,
    required this.jamMulai,
    required this.totalHadir,
    required this.totalIzin,
    required this.totalSakit,
    required this.totalAlpha,
    required this.persentaseHadir,
  });

  factory RekapAbsensiModel.fromJson(Map<String, dynamic> json) {
    return RekapAbsensiModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      prodi: json['prodi'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      sks: json['sks'] ?? 0,
      namaDosen: json['nama_dosen'] ?? '',
      hari: json['hari'] ?? '',
      jamMulai: json['jam_mulai'] ?? '',
      totalHadir: json['total_hadir'] ?? 0,
      totalIzin: json['total_izin'] ?? 0,
      totalSakit: json['total_sakit'] ?? 0,
      totalAlpha: json['total_alpha'] ?? 0,
      persentaseHadir: (json['persentase_hadir'] ?? 0).toDouble(),
    );
  }
}
