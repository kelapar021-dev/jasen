import 'package:flutter/material.dart';
import '../models/rekap_absensi_model.dart';
import '../services/api_service.dart';

class RekapProvider extends ChangeNotifier {
  List<RekapAbsensiModel> _list = [];
  bool _loading = false;
  String? _error;

  List<RekapAbsensiModel> get list => _list;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('rekap-absensi');
      _list = (res['data'] as List).map((e) => RekapAbsensiModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat rekap absensi';
    }
    _loading = false;
    notifyListeners();
  }
}
