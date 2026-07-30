import 'package:flutter/material.dart';
import '../models/krs_model.dart';
import '../services/api_service.dart';

class KrsProvider extends ChangeNotifier {
  List<KrsModel> _list = [];
  bool _loading = false;
  String? _error;
  String? _successMessage;

  List<KrsModel> get list => _list;
  bool get loading => _loading;
  String? get error => _error;
  String? get successMessage => _successMessage;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('krs');
      _list = (res['data'] as List).map((e) => KrsModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat data KRS';
    }
    _loading = false;
    notifyListeners();
  }

  Future<String?> create({
    required int mahasiswaId,
    required int tahunAkademikId,
    required int semester,
    required List<int> jadwalIds,
  }) async {
    _loading = true;
    _error = null;
    _successMessage = null;
    notifyListeners();

    try {
      final res = await ApiService.post('krs', body: {
        'mahasiswa_id': mahasiswaId,
        'tahun_akademik_id': tahunAkademikId,
        'semester': semester,
        'jadwal_ids': jadwalIds,
      });
      _successMessage = res['message'];
      await fetch();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal menyimpan KRS';
      return _error;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> delete(int id) async {
    try {
      await ApiService.delete('krs/$id');
      _successMessage = 'KRS berhasil dihapus';
      await fetch();
      return null;
    } on ApiException catch (e) {
      _error = e.message;
      return e.message;
    } catch (e) {
      _error = 'Gagal menghapus KRS';
      return _error;
    }
  }

  void clearMessages() {
    _error = null;
    _successMessage = null;
    notifyListeners();
  }
}
