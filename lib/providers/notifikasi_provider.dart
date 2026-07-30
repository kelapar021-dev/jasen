import 'package:flutter/material.dart';
import '../models/notifikasi_model.dart';
import '../services/api_service.dart';

class NotifikasiProvider extends ChangeNotifier {
  List<NotifikasiModel> _list = [];
  int _belumBaca = 0;
  bool _loading = false;
  String? _error;

  List<NotifikasiModel> get list => _list;
  int get belumBaca => _belumBaca;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('notifikasi');
      _list = (res['data'] as List).map((e) => NotifikasiModel.fromJson(e)).toList();
      _belumBaca = res['belum_baca'] ?? 0;
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat notifikasi';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> baca(int id) async {
    try {
      await ApiService.post('notifikasi/$id/baca');
      await fetch();
    } catch (e) {
      _error = 'Gagal menandai notifikasi';
      notifyListeners();
    }
  }
}
