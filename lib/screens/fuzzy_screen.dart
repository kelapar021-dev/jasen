import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fuzzy_provider.dart';

class FuzzyScreen extends StatefulWidget {
  const FuzzyScreen({super.key});

  @override
  State<FuzzyScreen> createState() => _FuzzyScreenState();
}

class _FuzzyScreenState extends State<FuzzyScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FuzzyProvider>().fetch();
    });
  }

  @override
  Widget build(BuildContext context) {
    final fuzzy = context.watch<FuzzyProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Evaluasi Fuzzy')),
      body: fuzzy.loading
          ? const Center(child: CircularProgressIndicator())
          : fuzzy.error != null
              ? Center(child: Text(fuzzy.error!))
              : fuzzy.list.isEmpty
                  ? const Center(child: Text('Belum ada evaluasi fuzzy'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: fuzzy.list.length,
                      itemBuilder: (_, i) {
                        final item = fuzzy.list[i];
                        return Card(
                          child: ListTile(
                            title: Text(item.namaMatkul),
                            subtitle: Text(
                              'Kehadiran: ${item.kehadiran}%\n'
                              'Tugas: ${item.nilaiTugas}\n'
                              'Aktif: ${item.keaktifanDiskusi}\n'
                              'Skor: ${item.skorFuzzy} (${item.keterangan})',
                            ),
                            isThreeLine: true,
                            trailing: Chip(
                              label: Text(item.keterangan, style: const TextStyle(fontSize: 11, color: Colors.white)),
                              color: WidgetStatePropertyAll(
                                item.keterangan == 'Lulus' ? Colors.green : item.keterangan == 'Marginal' ? Colors.orange : Colors.red,
                              ),
                            ),
                            onTap: () => Navigator.of(context).pushNamed('/fuzzy-detail', arguments: item),
                          ),
                        );
                      },
                    ),
    );
  }
}
