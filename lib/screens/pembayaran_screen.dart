import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaksi_provider.dart';

class PembayaranScreen extends StatefulWidget {
  const PembayaranScreen({super.key});

  @override
  State<PembayaranScreen> createState() => _PembayaranScreenState();
}

class _PembayaranScreenState extends State<PembayaranScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TransaksiProvider>().fetchPembayaran();
    });
  }

  Future<void> _delete(int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Pembayaran'),
        content: const Text('Yakin ingin menghapus data ini?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Hapus')),
        ],
      ),
    );

    if (ok == true && mounted) {
      final err = await context.read<TransaksiProvider>().deletePembayaran(id);
      if (mounted && err != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final trans = context.watch<TransaksiProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: trans.loading
          ? const Center(child: CircularProgressIndicator())
          : trans.error != null
              ? Center(child: Text(trans.error!))
              : trans.pembayaran.isEmpty
                  ? const Center(child: Text('Belum ada transaksi pembayaran'))
                  : RefreshIndicator(
                      onRefresh: () => context.read<TransaksiProvider>().fetchPembayaran(),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: trans.pembayaran.length,
                        itemBuilder: (_, i) {
                          final item = trans.pembayaran[i];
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
                                title: Text(item.jenisPembayaran),
                                subtitle: Text(
                                  '${item.kodeBayar}\n'
                                  'Rp ${item.jumlahBayar}\n'
                                  '${item.tanggalBayar}',
                                ),
                                isThreeLine: true,
                                trailing: Chip(
                                  label: Text(item.statusBayar, style: const TextStyle(fontSize: 11, color: Colors.white)),
                                  color: WidgetStatePropertyAll(
                                    item.statusBayar == 'Lunas' ? Colors.green : Colors.orange,
                                  ),
                                ),
                                onTap: () => Navigator.of(context).pushNamed('/pembayaran-detail', arguments: item),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/pembayaran-form').then((_) {
          if (mounted) context.read<TransaksiProvider>().fetchPembayaran();
        }),
        child: const Icon(Icons.add),
      ),
    );
  }
}
