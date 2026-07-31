import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/absensi_provider.dart';

class AbsensiScreen extends StatefulWidget {
  const AbsensiScreen({super.key});

  @override
  State<AbsensiScreen> createState() => _AbsensiScreenState();
}

class _AbsensiScreenState extends State<AbsensiScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AbsensiProvider>().fetch();
    });
  }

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

  String _verifikasiLabel(String status) {
    switch (status) {
      case 'Disetujui': return 'Disetujui';
      case 'Ditolak':   return 'Ditolak';
      default:          return 'Menunggu';
    }
  }

  @override
  Widget build(BuildContext context) {
    final absen = context.watch<AbsensiProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Absensi')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final prov = context.read<AbsensiProvider>();
          final ok = await Navigator.of(context).pushNamed('/absensi-form');
          if (ok == true && mounted) prov.fetch();
        },
        icon: const Icon(Icons.add),
        label: const Text('Isi Absensi'),
      ),
      body: absen.loading
          ? const Center(child: CircularProgressIndicator())
          : absen.error != null
              ? Center(child: Text(absen.error!))
              : absen.list.isEmpty
                  ? const Center(child: Text('Belum ada absensi'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: absen.list.length,
                      itemBuilder: (_, i) {
                        final item = absen.list[i];
                        return Card(
                          child: ListTile(
                            title: Text(item.namaMatkul),
                            subtitle: Text('Pertemuan ${item.pertemuanKe}\n${item.tanggal}'),
                            isThreeLine: true,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Chip(
                                  label: Text(item.status, style: const TextStyle(fontSize: 11, color: Colors.white)),
                                  color: WidgetStatePropertyAll(_statusColor(item.status)),
                                ),
                                const SizedBox(width: 6),
                                Chip(
                                  label: Text(
                                    _verifikasiLabel(item.statusVerifikasi),
                                    style: const TextStyle(fontSize: 11, color: Colors.white),
                                  ),
                                  color: WidgetStatePropertyAll(_verifikasiColor(item.statusVerifikasi)),
                                ),
                              ],
                            ),
                            onTap: () => Navigator.of(context).pushNamed('/absensi-detail', arguments: item),
                          ),
                        );
                      },
                    ),
    );
  }
}
