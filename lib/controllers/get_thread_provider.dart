import 'package:cuitanku/services/api_service.dart';
import 'package:flutter/foundation.dart';

import '../models/thread_model.dart';

class GetThreadProvider with ChangeNotifier {
  // setter
  List<ThreadModel> _data = [];
  bool _isLoading = false;
  String? _error;

  // getter
  List<ThreadModel> get data => _data;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // get threads
  Future<void> getThreads() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _data = await ApiService().getListThread();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
