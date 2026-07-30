import 'package:flutter/material.dart';
import '../models/fuzzy_model.dart';

class FuzzyDetailScreen extends StatelessWidget {
  final FuzzyModel item;
  const FuzzyDetailScreen({super.key, required this.item});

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
              _row('Nama', item.namaMahasiswa),
            ]),
            _infoCard(context, 'Mata Kuliah', [
              _row('Kode MK', item.kodeMk),
              _row('Nama MK', item.namaMatkul),
            ]),
            _infoCard(context, 'Nilai Komponen', [
              _row('Kehadiran', '${item.kehadiran}%'),
              _row('Nilai Tugas', item.nilaiTugas),
              _row('Keaktifan Diskusi', item.keaktifanDiskusi),
            ]),
            _infoCard(context, 'Hasil Evaluasi', [
              _row('Skor Fuzzy', item.skorFuzzy),
              Row(
                children: [
                  const SizedBox(width: 120, child: Text('Keterangan', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
                  Chip(
                    label: Text(item.keterangan, style: const TextStyle(fontSize: 12, color: Colors.white)),
                    color: WidgetStatePropertyAll(
                      item.keterangan == 'Lulus' ? Colors.green : item.keterangan == 'Marginal' ? Colors.orange : Colors.red,
                    ),
                  ),
                ],
              ),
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
