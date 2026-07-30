import 'package:flutter/material.dart';
import '../models/pembayaran_model.dart';
import '../models/nilai_model.dart';
import '../services/api_service.dart';

class TransaksiProvider extends ChangeNotifier {
  List<PembayaranModel> _pembayaran = [];
  List<NilaiModel> _nilai = [];
  bool _loading = false;
  String? _error;

  List<PembayaranModel> get pembayaran => _pembayaran;
  List<NilaiModel> get nilai => _nilai;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetchPembayaran() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('transaksi/pembayaran');
      _pembayaran = (res['data'] as List).map((e) => PembayaranModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat pembayaran';
    }
    _loading = false;
    notifyListeners();
  }

  Future<String?> createPembayaran(Map<String, dynamic> data) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.post('transaksi/pembayaran', body: data);
      await fetchPembayaran();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal menyimpan pembayaran';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> updatePembayaran(int id, Map<String, dynamic> data) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.put('transaksi/pembayaran/$id', body: data);
      await fetchPembayaran();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal mengupdate pembayaran';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> deletePembayaran(int id) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await ApiService.delete('transaksi/pembayaran/$id');
      await fetchPembayaran();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal menghapus pembayaran';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNilai() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('transaksi/nilai');
      _nilai = (res['data'] as List).map((e) => NilaiModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat nilai';
    }
    _loading = false;
    notifyListeners();
  }
}
