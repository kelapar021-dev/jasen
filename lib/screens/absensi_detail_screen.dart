import 'package:flutter/material.dart';

class AbsensiDetailScreen extends StatelessWidget {
  final dynamic item;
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

  Color _verifikasiColor(String status) {
    switch (status) {
      case 'Disetujui': return Colors.green;
      case 'Ditolak':   return Colors.red;
      default:          return Colors.orange;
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
            _infoCard(context, 'Verifikasi', [
              Row(
                children: [
                  const SizedBox(width: 120, child: Text('Verifikasi', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
                  Chip(
                    label: Text(item.statusVerifikasi ?? 'Menunggu', style: const TextStyle(fontSize: 12, color: Colors.white)),
                    color: WidgetStatePropertyAll(_verifikasiColor(item.statusVerifikasi ?? 'Menunggu')),
                  ),
                ],
              ),
              if (item.verifikator != null) _row('Diverifikasi Oleh', item.verifikator!),
              if (item.tanggalVerifikasi != null) _row('Tanggal', item.tanggalVerifikasi.toString()),
              if (item.alasanPenolakan != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alasan Penolakan', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.red.shade700)),
                        const SizedBox(height: 4),
                        Text(item.alasanPenolakan!, style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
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
