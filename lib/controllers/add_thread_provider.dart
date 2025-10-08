import 'package:cuitanku/services/api_service.dart';
import 'package:flutter/foundation.dart';

class AddThreadProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  String? _data;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get data => _data;

  Future<void> addThread(String title, String body) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _data = await ApiService().addThread(title, body);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
