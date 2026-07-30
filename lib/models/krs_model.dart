class KrsModel {
  final int id;
  final String nim;
  final String namaMahasiswa;
  final String prodi;
  final String namaMatkul;
  final String kodeMk;
  final int sks;
  final String namaDosen;
  final String hari;
  final String jamMulai;
  final String jamSelesai;
  final String tahun;
  final String semesterTahun;
  final String status;
  final String? keterangan;

  KrsModel({
    required this.id,
    required this.nim,
    required this.namaMahasiswa,
    required this.prodi,
    required this.namaMatkul,
    required this.kodeMk,
    required this.sks,
    required this.namaDosen,
    required this.hari,
    required this.jamMulai,
    required this.jamSelesai,
    required this.tahun,
    required this.semesterTahun,
    required this.status,
    this.keterangan,
  });

  factory KrsModel.fromJson(Map<String, dynamic> json) {
    return KrsModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      prodi: json['prodi'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      kodeMk: json['kode_mk'] ?? '',
      sks: json['sks'] ?? 0,
      namaDosen: json['nama_dosen'] ?? '',
      hari: json['hari'] ?? '',
      jamMulai: json['jam_mulai'] ?? '',
      jamSelesai: json['jam_selesai'] ?? '',
      tahun: json['tahun'] ?? '',
      semesterTahun: json['semester_tahun'] ?? '',
      status: json['status'] ?? '',
      keterangan: json['keterangan'],
    );
  }
}
