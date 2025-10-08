import 'package:cuitanku/models/thread_model.dart';
import 'package:cuitanku/services/api_service.dart';
import 'package:flutter/foundation.dart';

class EditThreadProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  String? _data;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get data => _data;

  Future<void> editThread(ThreadModel thread) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _data = await ApiService().editThread(thread);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
