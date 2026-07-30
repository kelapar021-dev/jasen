import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/rekap_provider.dart';

class RekapScreen extends StatefulWidget {
  const RekapScreen({super.key});

  @override
  State<RekapScreen> createState() => _RekapScreenState();
}

class _RekapScreenState extends State<RekapScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RekapProvider>().fetch();
    });
  }

  @override
  Widget build(BuildContext context) {
    final rekap = context.watch<RekapProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Rekap Absensi')),
      body: rekap.loading
          ? const Center(child: CircularProgressIndicator())
          : rekap.error != null
              ? Center(child: Text(rekap.error!))
              : rekap.list.isEmpty
                  ? const Center(child: Text('Belum ada rekap absensi'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: rekap.list.length,
                      itemBuilder: (_, i) {
                        final item = rekap.list[i];
                        return Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => Navigator.of(context).pushNamed('/rekap-detail', arguments: item),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.namaMatkul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  const SizedBox(height: 4),
                                  Text('${item.namaDosen} • ${item.sks} SKS'),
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
                                  const SizedBox(height: 8),
                                  LinearProgressIndicator(
                                    value: item.persentaseHadir / 100,
                                    color: item.persentaseHadir >= 75 ? Colors.green : Colors.red,
                                  ),
                                  const SizedBox(height: 4),
                                  Text('${item.persentaseHadir.toStringAsFixed(1)}% kehadiran'),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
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
}
