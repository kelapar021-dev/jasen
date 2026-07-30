import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _loading = false;
  String? _error;

  UserModel? get user => _user;
  bool get loading => _loading;
  bool get isLoggedIn => _user != null;
  String? get error => _error;

  Future<bool> login(String nim, String nama) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await ApiService.post('login', body: {
        'nim': nim,
        'nama': nama,
      }, auth: false);

      await ApiService.saveToken(res['token']);
      _user = UserModel.fromJson(res['user']);
      _loading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _loading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = 'Koneksi gagal: ${e.toString()}';
      _loading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> checkLogin() async {
    final token = await ApiService.getToken();
    if (token == null) return;

    try {
      final res = await ApiService.get('user');
      _user = UserModel.fromJson(res['user']);
      notifyListeners();
    } catch (_) {
      await ApiService.removeToken();
    }
  }

  Future<void> logout() async {
    try {
      await ApiService.post('logout');
    } catch (_) {}
    await ApiService.removeToken();
    _user = null;
    notifyListeners();
  }
}
