class NotifikasiModel {
  final int id;
  final String nim;
  final String namaMahasiswa;
  final String namaMatkul;
  final String pesan;
  final String tanggalKirim;
  final String statusBaca;

  NotifikasiModel({
    required this.id,
    required this.nim,
    required this.namaMahasiswa,
    required this.namaMatkul,
    required this.pesan,
    required this.tanggalKirim,
    required this.statusBaca,
  });

  factory NotifikasiModel.fromJson(Map<String, dynamic> json) {
    return NotifikasiModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      pesan: json['pesan'] ?? '',
      tanggalKirim: json['tanggal_kirim'] ?? '',
      statusBaca: json['status_baca'] ?? '',
    );
  }
}
