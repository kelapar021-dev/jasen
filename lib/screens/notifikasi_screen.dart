import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notifikasi_provider.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotifikasiProvider>().fetch();
    });
  }

  Color _matkulColor(String name) {
    final colors = [
      const Color(0xFF2563EB), const Color(0xFF0D2E6E), const Color(0xFF1D4ED8),
      const Color(0xFF3B82F6), const Color(0xFF60A5FA), const Color(0xFF7C3AED),
      const Color(0xFF0891B2), const Color(0xFF0E7490),
    ];
    return colors[name.hashCode.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final notif = context.watch<NotifikasiProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        actions: [
          if (notif.belumBaca > 0)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Chip(label: Text('${notif.belumBaca} baru')),
            ),
        ],
      ),
      body: notif.loading
          ? const Center(child: CircularProgressIndicator())
          : notif.error != null
              ? Center(child: Text(notif.error!))
              : notif.list.isEmpty
                  ? const Center(child: Text('Tidak ada notifikasi'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: notif.list.length,
                      itemBuilder: (_, i) {
                        final item = notif.list[i];
                        final color = _matkulColor(item.namaMatkul);
                        final isUnread = item.statusBaca == 'Belum';
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border(left: BorderSide(color: color, width: 4)),
                              color: isUnread ? color.withAlpha(15) : Colors.white,
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: color.withAlpha(30),
                                child: Icon(
                                  isUnread ? Icons.mark_email_unread : Icons.mark_email_read,
                                  color: color, size: 20,
                                ),
                              ),
                              title: Text(item.namaMatkul, style: TextStyle(fontWeight: FontWeight.bold, color: color)),
                              subtitle: Text(item.pesan, maxLines: 2, overflow: TextOverflow.ellipsis),
                              isThreeLine: true,
                              onTap: () {
                                if (item.statusBaca == 'Belum') {
                                  context.read<NotifikasiProvider>().baca(item.id);
                                }
                                Navigator.of(context).pushNamed('/notifikasi-detail', arguments: item);
                              },
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}
