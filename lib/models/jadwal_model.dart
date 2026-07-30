class JadwalModel {
  final int id;
  final String namaMatkul;
  final String kodeMk;
  final int sks;
  final String namaDosen;
  final String namaRuangan;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String tahun;
  final String semester;

  JadwalModel({
    required this.id,
    required this.namaMatkul,
    required this.kodeMk,
    required this.sks,
    required this.namaDosen,
    required this.namaRuangan,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.tahun,
    required this.semester,
  });

  factory JadwalModel.fromJson(Map<String, dynamic> json) {
    return JadwalModel(
      id: json['id'] ?? 0,
      namaMatkul: json['nama_matkul'] ?? '',
      kodeMk: json['kode_mk'] ?? '',
      sks: json['sks'] ?? 0,
      namaDosen: json['nama_dosen'] ?? '',
      namaRuangan: json['nama_ruangan'] ?? '',
      hari: json['hari'] ?? '',
      jamMulai: json['jam_mulai'] ?? '',
      jamSelesai: json['jam_selesai'] ?? '',
      tahun: json['tahun'] ?? '',
      semester: json['semester'] ?? '',
    );
  }
}
