import 'package:flutter/material.dart';
import '../models/rekap_absensi_model.dart';

class RekapDetailScreen extends StatelessWidget {
  final RekapAbsensiModel item;
  const RekapDetailScreen({super.key, required this.item});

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
              _row('Nama MK', item.namaMatkul),
              _row('SKS', item.sks.toString()),
              _row('Dosen', item.namaDosen),
            ]),
            _infoCard(context, 'Jadwal', [
              _row('Hari', item.hari),
              _row('Jam', item.jamMulai),
            ]),
            _infoCard(context, 'Rekap Kehadiran', [
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat('Hadir', item.totalHadir, Colors.green),
                  _stat('Izin', item.totalIzin, Colors.blue),
                  _stat('Sakit', item.totalSakit, Colors.orange),
                  _stat('Alpha', item.totalAlpha, Colors.red),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: item.persentaseHadir / 100,
                color: item.persentaseHadir >= 75 ? Colors.green : Colors.red,
              ),
              const SizedBox(height: 4),
              Text('${item.persentaseHadir.toStringAsFixed(1)}% kehadiran',
                  style: const TextStyle(fontWeight: FontWeight.w500)),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, int value, Color color) {
    return Column(
      children: [
        Text('$value', style: TextStyle(fontWeight: FontWeight.bold, color: color, fontSize: 18)),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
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
