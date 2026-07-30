import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/jadwal_provider.dart';

class JadwalScreen extends StatefulWidget {
  const JadwalScreen({super.key});

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<JadwalProvider>().fetch();
    });
  }

  @override
  Widget build(BuildContext context) {
    final jadwal = context.watch<JadwalProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Kuliah')),
      body: jadwal.loading
          ? const Center(child: CircularProgressIndicator())
          : jadwal.error != null
              ? Center(child: Text(jadwal.error!))
              : jadwal.list.isEmpty
                  ? const Center(child: Text('Belum ada jadwal'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: jadwal.list.length,
                      itemBuilder: (_, i) {
                        final item = jadwal.list[i];
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(child: Text(item.hari[0])),
                            title: Text(item.namaMatkul),
                            subtitle: Text('${item.kodeMk} • ${item.sks} SKS\n${item.hari} ${item.jamMulai}-${item.jamSelesai}\n${item.namaDosen} • ${item.namaRuangan}'),
                            isThreeLine: true,
                            onTap: () => Navigator.of(context).pushNamed('/jadwal-detail', arguments: item),
                          ),
                        );
                      },
                    ),
    );
  }
}
