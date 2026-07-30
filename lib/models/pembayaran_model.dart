class PembayaranModel {
  final int id;
  final String nim;
  final String nama;
  final String kodeBayar;
  final String jenisPembayaran;
  final String jumlahBayar;
  final String tanggalBayar;
  final String batasBayar;
  final String metodeBayar;
  final String statusBayar;
  final String? keterangan;

  PembayaranModel({
    required this.id,
    required this.nim,
    required this.nama,
    required this.kodeBayar,
    required this.jenisPembayaran,
    required this.jumlahBayar,
    required this.tanggalBayar,
    required this.batasBayar,
    required this.metodeBayar,
    required this.statusBayar,
    this.keterangan,
  });

  factory PembayaranModel.fromJson(Map<String, dynamic> json) {
    return PembayaranModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      nama: json['nama'] ?? '',
      kodeBayar: json['kode_bayar'] ?? '',
      jenisPembayaran: json['jenis_pembayaran'] ?? '',
      jumlahBayar: json['jumlah_bayar'] ?? '',
      tanggalBayar: json['tanggal_bayar'] ?? '',
      batasBayar: json['batas_bayar'] ?? '',
      metodeBayar: json['metode_bayar'] ?? '',
      statusBayar: json['status_bayar'] ?? '',
      keterangan: json['keterangan'],
    );
  }
}
