import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaksi_provider.dart';

class NilaiScreen extends StatefulWidget {
  const NilaiScreen({super.key});

  @override
  State<NilaiScreen> createState() => _NilaiScreenState();
}

class _NilaiScreenState extends State<NilaiScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransaksiProvider>().fetchNilai();
    });
  }

  Color _nilaiColor(String huruf) {
    switch (huruf.toUpperCase()) {
      case 'A': return Colors.green;
      case 'B': return Colors.blue;
      case 'C': return Colors.orange;
      case 'D': return Colors.red;
      case 'E': return Colors.red.shade900;
      default:  return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final trans = context.watch<TransaksiProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Nilai')),
      body: trans.loading
          ? const Center(child: CircularProgressIndicator())
          : trans.error != null
              ? Center(child: Text(trans.error!))
              : trans.nilai.isEmpty
                  ? const Center(child: Text('Belum ada nilai'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: trans.nilai.length,
                      itemBuilder: (_, i) {
                        final item = trans.nilai[i];
                        return Card(
                          child: ListTile(
                            title: Text(item.namaMatkul),
                            subtitle: Text('${item.kodeMatkul} • ${item.sks} SKS\nSemester ${item.semester} • ${item.tahunAjaran}'),
                            isThreeLine: true,
                            trailing: CircleAvatar(
                              backgroundColor: _nilaiColor(item.nilaiHuruf),
                              child: Text(item.nilaiHuruf, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                            onTap: () => Navigator.of(context).pushNamed('/nilai-detail', arguments: item),
                          ),
                        );
                      },
                    ),
    );
  }
}
