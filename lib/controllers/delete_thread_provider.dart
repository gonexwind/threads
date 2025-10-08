import 'package:cuitanku/services/api_service.dart';
import 'package:flutter/foundation.dart';

class DeleteThreadProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  String? _data;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get data => _data;

  Future<void> deleteThread(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _data = await ApiService().deleteThread(id);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
