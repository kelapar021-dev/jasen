import 'package:flutter/material.dart';
import '../models/jadwal_model.dart';
import '../services/api_service.dart';

class JadwalProvider extends ChangeNotifier {
  List<JadwalModel> _list = [];
  bool _loading = false;
  String? _error;

  List<JadwalModel> get list => _list;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('jadwal');
      _list = (res['data'] as List).map((e) => JadwalModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat jadwal';
    }
    _loading = false;
    notifyListeners();
  }
}
