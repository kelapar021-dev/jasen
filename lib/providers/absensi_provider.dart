import 'package:flutter/material.dart';
import '../models/absensi_model.dart';
import '../services/api_service.dart';

class AbsensiProvider extends ChangeNotifier {
  List<AbsensiModel> _list = [];
  bool _loading = false;
  String? _error;

  List<AbsensiModel> get list => _list;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('absensi');
      _list = (res['data'] as List).map((e) => AbsensiModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat absensi';
    }
    _loading = false;
    notifyListeners();
  }
}
