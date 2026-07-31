class TransaksiAbsensiModel {
  final int id;
  final String namaMahasiswa;
  final String nim;
  final String namaMatkul;
  final String namaDosen;
  final String tanggal;
  final int pertemuanKe;
  final String? topik;
  final String status;
  final String? keterangan;
  final String statusVerifikasi;
  final String? verifikator;
  final String? tanggalVerifikasi;
  final String? alasanPenolakan;

  TransaksiAbsensiModel({
    required this.id,
    required this.namaMahasiswa,
    required this.nim,
    required this.namaMatkul,
    required this.namaDosen,
    required this.tanggal,
    required this.pertemuanKe,
    this.topik,
    required this.status,
    this.keterangan,
    this.statusVerifikasi = 'Menunggu',
    this.verifikator,
    this.tanggalVerifikasi,
    this.alasanPenolakan,
  });

  factory TransaksiAbsensiModel.fromJson(Map<String, dynamic> json) {
    return TransaksiAbsensiModel(
      id: json['id'] ?? 0,
      namaMahasiswa: json['nama_mahasiswa'] ?? '',
      nim: json['nim'] ?? '',
      namaMatkul: json['nama_matkul'] ?? '',
      namaDosen: json['nama_dosen'] ?? '',
      tanggal: json['tanggal'] ?? '',
      pertemuanKe: json['pertemuan_ke'] ?? 0,
      topik: json['topik'],
      status: json['status_hadir'] ?? '',
      keterangan: json['keterangan'],
      statusVerifikasi: json['status_verifikasi'] ?? 'Menunggu',
      verifikator: json['verifikator'],
      tanggalVerifikasi: json['tanggal_verifikasi'],
      alasanPenolakan: json['alasan_penolakan'],
    );
  }
}

class PertemuanOptionModel {
  final int id;
  final int pertemuanKe;
  final String tanggal;
  final String? topik;
  final String namaMatkul;
  final String namaDosen;

  PertemuanOptionModel({
    required this.id,
    required this.pertemuanKe,
    required this.tanggal,
    this.topik,
    required this.namaMatkul,
    required this.namaDosen,
  });

  factory PertemuanOptionModel.fromJson(Map<String, dynamic> json) {
    return PertemuanOptionModel(
      id: json['id'] ?? 0,
      pertemuanKe: json['pertemuan_ke'] ?? 0,
      tanggal: json['tanggal'] ?? '',
      topik: json['topik'],
      namaMatkul: json['nama_matkul'] ?? '',
      namaDosen: json['nama_dosen'] ?? '',
    );
  }
}
