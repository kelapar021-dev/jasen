import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaksi_absensi_model.dart';
import '../providers/absensi_provider.dart';

class AbsensiFormScreen extends StatefulWidget {
  const AbsensiFormScreen({super.key});

  @override
  State<AbsensiFormScreen> createState() => _AbsensiFormScreenState();
}

class _AbsensiFormScreenState extends State<AbsensiFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _keteranganCtrl = TextEditingController();

  PertemuanOptionModel? _selected;
  String _status = 'Hadir';
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AbsensiProvider>().fetchPertemuan();
    });
  }

  @override
  void dispose() {
    _keteranganCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    final prov = context.read<AbsensiProvider>();
    final err = await prov.create({
      'nama_matkul': _selected!.namaMatkul,
      'nama_dosen': _selected!.namaDosen,
      'tanggal': _selected!.tanggal,
      'pertemuan_ke': _selected!.pertemuanKe,
      'status_hadir': _status,
      'keterangan':
          _keteranganCtrl.text.trim().isEmpty ? null : _keteranganCtrl.text.trim(),
    });

    if (!mounted) return;

    if (err == null) {
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }

    setState(() => _submitting = false);
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<AbsensiProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Isi Absensi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (prov.formLoading) const LinearProgressIndicator(),
              const SizedBox(height: 8),
              DropdownButtonFormField<PertemuanOptionModel>(
                initialValue: _selected,
                decoration: const InputDecoration(labelText: 'Pilih Pertemuan'),
                items: prov.pertemuan
                    .map((p) => DropdownMenuItem(
                          value: p,
                          child: Text(
                              '${p.namaMatkul} - Pertemuan ${p.pertemuanKe} (${p.tanggal})'),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _selected = v),
                validator: (v) => v == null ? 'Pilih pertemuan' : null,
              ),
              const SizedBox(height: 16),
              if (_selected != null) ...[
                _infoField('Mata Kuliah', _selected!.namaMatkul),
                _infoField('Dosen', _selected!.namaDosen),
                _infoField('Tanggal', _selected!.tanggal),
                if (_selected!.topik != null) _infoField('Topik', _selected!.topik!),
                const SizedBox(height: 16),
              ],
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status Kehadiran'),
                items: ['Hadir', 'Izin', 'Sakit', 'Alfa']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _status = v ?? 'Hadir'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _keteranganCtrl,
                decoration: const InputDecoration(labelText: 'Keterangan (opsional)'),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.orange.shade700, size: 18),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Absensi akan diverifikasi oleh dosen atau staf TU sebelum masuk rekap.',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? const SizedBox(
                          height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label,
                style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
