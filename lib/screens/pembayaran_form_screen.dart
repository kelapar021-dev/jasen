import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pembayaran_model.dart';
import '../providers/transaksi_provider.dart';

class PembayaranFormScreen extends StatefulWidget {
  final PembayaranModel? editData;

  const PembayaranFormScreen({super.key, this.editData});

  @override
  State<PembayaranFormScreen> createState() => _PembayaranFormScreenState();
}

class _PembayaranFormScreenState extends State<PembayaranFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _kodeBayarCtrl;
  late final TextEditingController _jumlahBayarCtrl;
  late final TextEditingController _keteranganCtrl;

  String _jenisPembayaran = 'SPP';
  String _metodeBayar = 'Transfer';
  String _statusBayar = 'Lunas';
  DateTime _tanggalBayar = DateTime.now();
  DateTime _batasBayar = DateTime.now().add(const Duration(days: 30));
  bool _submitting = false;

  bool get _isEdit => widget.editData != null;

  @override
  void initState() {
    super.initState();
    _kodeBayarCtrl = TextEditingController(text: widget.editData?.kodeBayar ?? '');
    _jumlahBayarCtrl = TextEditingController(text: widget.editData?.jumlahBayar ?? '');
    _keteranganCtrl = TextEditingController(text: widget.editData?.keterangan ?? '');

    if (widget.editData != null) {
      _jenisPembayaran = widget.editData!.jenisPembayaran;
      _metodeBayar = widget.editData!.metodeBayar;
      _statusBayar = widget.editData!.statusBayar;
      _tanggalBayar = DateTime.tryParse(widget.editData!.tanggalBayar) ?? DateTime.now();
      _batasBayar = DateTime.tryParse(widget.editData!.batasBayar) ?? DateTime.now();
    }
  }

  @override
  void dispose() {
    _kodeBayarCtrl.dispose();
    _jumlahBayarCtrl.dispose();
    _keteranganCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate(DateTime initial, ValueChanged<DateTime> onPicked) async {
    final d = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (d != null) onPicked(d);
  }

  String _fmt(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    final data = {
      'kode_bayar': _kodeBayarCtrl.text.trim(),
      'jenis_pembayaran': _jenisPembayaran,
      'jumlah_bayar': _jumlahBayarCtrl.text.trim(),
      'tanggal_bayar': _fmt(_tanggalBayar),
      'batas_bayar': _fmt(_batasBayar),
      'metode_bayar': _metodeBayar,
      'status_bayar': _statusBayar,
      'keterangan': _keteranganCtrl.text.trim().isEmpty ? null : _keteranganCtrl.text.trim(),
    };

    final prov = context.read<TransaksiProvider>();
    String? err;

    if (_isEdit) {
      err = await prov.updatePembayaran(widget.editData!.id, data);
    } else {
      err = await prov.createPembayaran(data);
    }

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
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? 'Edit Pembayaran' : 'Tambah Pembayaran')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _kodeBayarCtrl,
                decoration: const InputDecoration(labelText: 'Kode Bayar'),
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _jenisPembayaran,
                decoration: const InputDecoration(labelText: 'Jenis Pembayaran'),
                items: ['SPP', 'UKT', 'Herregistrasi', 'Praktikum', 'Wisuda', 'Seminar', 'Lainnya']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _jenisPembayaran = v ?? 'SPP'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _jumlahBayarCtrl,
                decoration: const InputDecoration(labelText: 'Jumlah Bayar'),
                keyboardType: TextInputType.number,
                validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Tanggal Bayar'),
                subtitle: Text(_fmt(_tanggalBayar)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _pickDate(_tanggalBayar, (d) => setState(() => _tanggalBayar = d)),
              ),
              ListTile(
                title: const Text('Batas Bayar'),
                subtitle: Text(_fmt(_batasBayar)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _pickDate(_batasBayar, (d) => setState(() => _batasBayar = d)),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _metodeBayar,
                decoration: const InputDecoration(labelText: 'Metode Bayar'),
                items: ['Transfer', 'Transfer Bank', 'Tunai', 'Kartu Kredit', 'Virtual Account']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _metodeBayar = v ?? 'Transfer'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _statusBayar,
                decoration: const InputDecoration(labelText: 'Status'),
                items: ['Lunas', 'Angsuran', 'Tertunda']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _statusBayar = v ?? 'Lunas'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _keteranganCtrl,
                decoration: const InputDecoration(labelText: 'Keterangan (opsional)'),
                maxLines: 2,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitting ? null : _submit,
                  child: _submitting
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(_isEdit ? 'Update' : 'Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
