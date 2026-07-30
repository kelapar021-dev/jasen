class AbsensiModel {
  final int id;
  final String namaMahasiswa;
  final String nim;
  final String namaMatkul;
  final String namaDosen;
  final int pertemuanKe;
  final String tanggal;
  final String? topik;
  final String status;
  final String? keterangan;

  AbsensiModel({
    required this.id,
    required this.namaMahasiswa,
    required this.nim,
    required this.namaMatkul,
    required this.namaDosen,
    required this.pertemuanKe,
    required this.tanggal,
    this.topik,
    required this.status,
    this.keterangan,
  });

  factory AbsensiModel.fromJson(Map<String, dynamic> json) {
    return AbsensiModel(
      id: json['id'] ?? 0,
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      nim: json['nim'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      namaDosen: json['nama_dosen'] ?? '',
      pertemuanKe: json['pertemuan_ke'] ?? 0,
      tanggal: json['tanggal'] ?? '',
      topik: json['topik'],
      status: json['status'] ?? '',
      keterangan: json['keterangan'],
    );
  }
}
