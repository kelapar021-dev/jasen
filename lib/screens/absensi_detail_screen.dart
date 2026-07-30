import 'package:flutter/material.dart';
import '../models/absensi_model.dart';

class AbsensiDetailScreen extends StatelessWidget {
  final AbsensiModel item;
  const AbsensiDetailScreen({super.key, required this.item});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'hadir': return Colors.green;
      case 'sakit': return Colors.orange;
      case 'izin':  return Colors.blue;
      case 'alpha': return Colors.red;
      default:      return Colors.grey;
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
              _row('Nama', item.namaMahasiswa),
            ]),
            _infoCard(context, 'Mata Kuliah', [
              _row('Nama MK', item.namaMatkul),
              _row('Dosen', item.namaDosen),
            ]),
            _infoCard(context, 'Detail Pertemuan', [
              _row('Pertemuan Ke', item.pertemuanKe.toString()),
              _row('Tanggal', item.tanggal),
              if (item.topik != null) _row('Topik', item.topik!),
            ]),
            _infoCard(context, 'Status', [
              Row(
                children: [
                  const SizedBox(width: 120, child: Text('Status', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
                  Chip(
                    label: Text(item.status, style: const TextStyle(fontSize: 12, color: Colors.white)),
                    color: WidgetStatePropertyAll(_statusColor(item.status)),
                  ),
                ],
              ),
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
