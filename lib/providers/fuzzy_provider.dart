import 'package:flutter/material.dart';
import '../models/fuzzy_model.dart';
import '../services/api_service.dart';

class FuzzyProvider extends ChangeNotifier {
  List<FuzzyModel> _list = [];
  bool _loading = false;
  String? _error;

  List<FuzzyModel> get list => _list;
  bool get loading => _loading;
  String? get error => _error;

  Future<void> fetch() async {
    _loading = true;
    notifyListeners();
    try {
      final res = await ApiService.get('fuzzy');
      _list = (res['data'] as List).map((e) => FuzzyModel.fromJson(e)).toList();
      _error = null;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'Gagal memuat fuzzy';
    }
    _loading = false;
    notifyListeners();
  }
}
