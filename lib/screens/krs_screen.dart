import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/krs_provider.dart';

class KrsScreen extends StatefulWidget {
  const KrsScreen({super.key});

  @override
  State<KrsScreen> createState() => _KrsScreenState();
}

class _KrsScreenState extends State<KrsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<KrsProvider>().fetch();
    });
  }

  Future<void> _delete(int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus KRS'),
        content: const Text('Yakin ingin menghapus KRS ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
        ],
      ),
    );

    if (ok == true && mounted) {
      final err = await context.read<KrsProvider>().delete(id);
      if (mounted && err != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final krs = context.watch<KrsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('KRS')),
      body: krs.loading
          ? const Center(child: CircularProgressIndicator())
          : krs.error != null
              ? Center(child: Text(krs.error!))
              : krs.list.isEmpty
                  ? const Center(child: Text('Belum ada KRS'))
                  : RefreshIndicator(
                      onRefresh: () => context.read<KrsProvider>().fetch(),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: krs.list.length,
                        itemBuilder: (_, i) {
                          final item = krs.list[i];
                          return Dismissible(
                            key: ValueKey(item.id),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              color: Colors.red,
                              child: const Icon(Icons.delete, color: Colors.white),
                            ),
                            confirmDismiss: (_) async {
                              await _delete(item.id);
                              return false;
                            },
                            child: Card(
                              child: ListTile(
                                title: Text(item.namaMatkul),
                                subtitle: Text(
                                  '${item.kodeMk} • ${item.sks} SKS\n'
                                  '${item.hari} ${item.jamMulai}-${item.jamSelesai}\n'
                                  '${item.namaDosen}',
                                ),
                                isThreeLine: true,
                                trailing: Chip(
                                  label: Text(item.status, style: const TextStyle(fontSize: 11)),
                                  color: WidgetStatePropertyAll(
                                    item.status == 'Disetujui'
                                        ? Colors.green
                                        : item.status == 'Ditolak'
                                            ? Colors.red
                                            : Colors.orange,
                                  ),
                                ),
                                onTap: () => Navigator.of(context).pushNamed('/krs-detail', arguments: item),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/krs-form').then((_) {
          if (mounted) context.read<KrsProvider>().fetch();
        }),
        child: const Icon(Icons.add),
      ),
    );
  }
}
