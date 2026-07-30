import 'package:flutter/material.dart';
import '../models/nilai_model.dart';

class NilaiDetailScreen extends StatelessWidget {
  final NilaiModel item;
  const NilaiDetailScreen({super.key, required this.item});

  Color _nilaiColor(String huruf) {
    switch (huruf.toUpperCase()) {
      case 'A': return Colors.green;
      case 'B': return Colors.blue;
      case 'C': return Colors.orange;
      case 'D': return Colors.red;
      case 'E': return Colors.red.shade900;
      default:  return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.namaMatkul)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(context, 'Mahasiswa', [
              _row('NIM', item.nim),
              _row('Nama', item.nama),
            ]),
            _infoCard(context, 'Mata Kuliah', [
              _row('Kode MK', item.kodeMatkul),
              _row('Nama MK', item.namaMatkul),
              _row('SKS', item.sks.toString()),
              _row('Semester', item.semester),
              _row('Tahun Ajaran', item.tahunAjaran),
            ]),
            _infoCard(context, 'Nilai', [
              _row('Nilai Angka', item.nilaiAngka),
              Row(
                children: [
                  const SizedBox(width: 120, child: Text('Nilai Huruf', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
                  CircleAvatar(
                    backgroundColor: _nilaiColor(item.nilaiHuruf),
                    child: Text(item.nilaiHuruf, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              _row('Bobot', item.bobotNilai),
            ]),
            _infoCard(context, 'Status', [
              _row('Status', item.statusNilai),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(BuildContext context, String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
