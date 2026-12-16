import 'package:flutter/foundation.dart';
import '../models/chat_model.dart';
import '../services/chat_service.dart';

class ChatController extends ChangeNotifier {
  final ChatService _service;

  ChatController({ChatService? service})
      : _service = service ?? ChatService();

  ChatModel _state = const ChatModel();
  bool _isLoading = false;
  bool _isDisposed = false;

  ChatModel get state => _state;
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _state = await _service.fetchInitialData();
    } finally {
      _isLoading = false;
      if (!_isDisposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  void incrementCount() {
    _state = _service.increment(_state);
    notifyListeners();
  }
}
