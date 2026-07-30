import 'package:flutter/material.dart';
import '../models/krs_model.dart';

class KrsDetailScreen extends StatelessWidget {
  final KrsModel item;
  const KrsDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.namaMatkul)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(context, 'Informasi Umum', [
              _row('NIM', item.nim),
              _row('Nama', item.namaMahasiswa),
              _row('Prodi', item.prodi),
            ]),
            _infoCard(context, 'Mata Kuliah', [
              _row('Kode MK', item.kodeMk),
              _row('Nama MK', item.namaMatkul),
              _row('SKS', item.sks.toString()),
              _row('Dosen', item.namaDosen),
            ]),
            _infoCard(context, 'Jadwal', [
              _row('Hari', item.hari),
              _row('Jam', '${item.jamMulai} - ${item.jamSelesai}'),
              _row('Tahun', item.tahun),
              _row('Semester', item.semesterTahun),
            ]),
            _infoCard(context, 'Status', [
              _row('Status', item.status),
              if (item.keterangan != null) _row('Keterangan', item.keterangan!),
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
