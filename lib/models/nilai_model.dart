class NilaiModel {
  final int id;
  final String nim;
  final String nama;
  final String kodeMatkul;
  final String namaMatkul;
  final int sks;
  final String semester;
  final String tahunAjaran;
  final String nilaiAngka;
  final String nilaiHuruf;
  final String bobotNilai;
  final String statusNilai;

  NilaiModel({
    required this.id,
    required this.nim,
    required this.nama,
    required this.kodeMatkul,
    required this.namaMatkul,
    required this.sks,
    required this.semester,
    required this.tahunAjaran,
    required this.nilaiAngka,
    required this.nilaiHuruf,
    required this.bobotNilai,
    required this.statusNilai,
  });

  factory NilaiModel.fromJson(Map<String, dynamic> json) {
    return NilaiModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      nama: json['nama'] ?? '',
      kodeMatkul: json['kode_matkul'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      sks: json['sks'] ?? 0,
      semester: json['semester']?.toString() ?? '',
      tahunAjaran: json['tahun_ajaran'] ?? '',
      nilaiAngka: json['nilai_angka']?.toString() ?? '',
      nilaiHuruf: json['nilai_huruf'] ?? '',
      bobotNilai: json['bobot_nilai']?.toString() ?? '',
      statusNilai: json['status_nilai'] ?? '',
    );
  }
}
