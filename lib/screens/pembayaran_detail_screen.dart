import 'package:flutter/material.dart';
import '../models/pembayaran_model.dart';

class PembayaranDetailScreen extends StatelessWidget {
  final PembayaranModel item;
  const PembayaranDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.jenisPembayaran)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _infoCard(context, 'Informasi Umum', [
              _row('NIM', item.nim),
              _row('Nama', item.nama),
              _row('Kode Bayar', item.kodeBayar),
            ]),
            _infoCard(context, 'Detail Pembayaran', [
              _row('Jenis', item.jenisPembayaran),
              _row('Jumlah', 'Rp ${item.jumlahBayar}'),
              _row('Tanggal Bayar', item.tanggalBayar),
              _row('Batas Bayar', item.batasBayar),
              _row('Metode', item.metodeBayar),
            ]),
            _infoCard(context, 'Status', [
              Row(
                children: [
                  const SizedBox(width: 120, child: Text('Status', style: TextStyle(fontWeight: FontWeight.w500, color: Colors.grey))),
                  Chip(
                    label: Text(item.statusBayar, style: const TextStyle(fontSize: 12, color: Colors.white)),
                    color: WidgetStatePropertyAll(
                      item.statusBayar == 'Lunas' ? Colors.green : Colors.orange,
                    ),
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
