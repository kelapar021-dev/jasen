class UserModel {
  final int id;
  final String nim;
  final String nama;
  final String prodi;
  final String fakultas;
  final int? semester;
  final String? email;
  final String? noHp;
  final String? ipk;

  UserModel({
    required this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.fakultas,
    this.semester,
    this.email,
    this.noHp,
    this.ipk,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      nim: json['nim'] ?? '',
      nama: json['nama'] ?? '',
      prodi: json['prodi'] ?? '',
      fakultas: json['fakultas'] ?? '',
      semester: json['semester'],
      email: json['email'],
      noHp: json['no_hp'],
      ipk: json['ipk']?.toString(),
    );
  }
}
