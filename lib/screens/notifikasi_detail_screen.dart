import 'package:flutter/material.dart';
import '../models/notifikasi_model.dart';

class NotifikasiDetailScreen extends StatelessWidget {
  final NotifikasiModel item;
  const NotifikasiDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Notifikasi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(context, 'Informasi', [
              _row('NIM', item.nim),
              _row('Nama', item.namaMahasiswa),
              _row('Mata Kuliah', item.namaMatkul),
              _row('Tanggal Kirim', item.tanggalKirim),
              _row('Status', item.statusBaca),
            ]),
            _infoCard(context, 'Pesan', [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(item.pesan, style: const TextStyle(fontSize: 15)),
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
