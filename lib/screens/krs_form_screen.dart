import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/krs_provider.dart';
import '../services/api_service.dart';

class KrsFormScreen extends StatefulWidget {
  const KrsFormScreen({super.key});

  @override
  State<KrsFormScreen> createState() => _KrsFormScreenState();
}

class _KrsFormScreenState extends State<KrsFormScreen> {
  bool _loading = false;
  List<dynamic> _jadwal = [];
  Map<String, dynamic>? _tahunAkademik;
  final Set<int> _selectedIds = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final res = await ApiService.get('krs/jadwal-tersedia');
      _jadwal = res['data'] as List;
      _tahunAkademik = res['tahun_akademik'] as Map<String, dynamic>?;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat data';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _submit() async {
    if (_selectedIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih minimal 1 jadwal')),
      );
      return;
    }

    final user = context.read<AuthProvider>().user;
    if (user == null) return;

    final krsProv = context.read<KrsProvider>();
    final err = await krsProv.create(
      mahasiswaId: user.id,
      tahunAkademikId: _tahunAkademik?['id'] ?? 0,
      semester: user.semester ?? 1,
      jadwalIds: _selectedIds.toList(),
    );

    if (!mounted) return;

    if (err == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(krsProv.successMessage ?? 'KRS berhasil diajukan')),
      );
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat KRS')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : Column(
                  children: [
                    if (_tahunAkademik != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        color: Theme.of(context).primaryColor.withAlpha(20),
                        child: Text(
                          'Tahun Akademik: ${_tahunAkademik!['tahun']} - ${_tahunAkademik!['semester']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Pilih mata kuliah yang akan diambil:',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _jadwal.length,
                        itemBuilder: (_, i) {
                          final j = _jadwal[i];
                          final selected = _selectedIds.contains(j['id']);
                          return Card(
                            color: selected ? Theme.of(context).primaryColor.withAlpha(30) : null,
                            child: CheckboxListTile(
                              value: selected,
                              onChanged: (v) {
                                setState(() {
                                  if (v == true) {
                                    _selectedIds.add(j['id']);
                                  } else {
                                    _selectedIds.remove(j['id']);
                                  }
                                });
                              },
                              title: Text(j['nama_matkul'] ?? ''),
                              subtitle: Text(
                                '${j['kode_mk'] ?? ''} • ${j['sks'] ?? 0} SKS\n'
                                '${j['hari'] ?? ''} ${j['jam_mulai'] ?? ''}-${j['jam_selesai'] ?? ''}\n'
                                '${j['nama_dosen'] ?? ''}',
                              ),
                              isThreeLine: true,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
      floatingActionButton: _loading || _error != null
          ? null
          : FloatingActionButton.extended(
              onPressed: _submit,
              icon: const Icon(Icons.send),
              label: Text('Ajukan (${_selectedIds.length})'),
            ),
    );
  }
}
