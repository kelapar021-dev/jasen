import 'package:flutter/material.dart';
import '../models/transaksi_absensi_model.dart';
import '../services/api_service.dart';

class AbsensiProvider extends ChangeNotifier {
  List<TransaksiAbsensiModel> _list = [];
  List<PertemuanOptionModel> _pertemuan = [];
  bool _loading = false;
  bool _formLoading = false;
  String? _error;

  List<TransaksiAbsensiModel> get list => _list;
  List<PertemuanOptionModel> get pertemuan => _pertemuan;
  bool get loading => _loading;
  bool get formLoading => _formLoading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('transaksi/absensi');
      _list = (res['data'] as List)
          .map((e) => TransaksiAbsensiModel.fromJson(e))
          .toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat absensi';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> fetchPertemuan() async {
    _formLoading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('transaksi/absensi/pertemuan');
      _pertemuan = (res['data'] as List)
          .map((e) => PertemuanOptionModel.fromJson(e))
          .toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat daftar pertemuan';
    }
    _formLoading = false;
    notifyListeners();
  }

  Future<String?> create(Map<String, dynamic> data) async {
    _formLoading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.post('transaksi/absensi', body: data);
      await fetch();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal menyimpan absensi';
      return _error;
    } finally {
      _formLoading = false;
      notifyListeners();
    }
  }
}
