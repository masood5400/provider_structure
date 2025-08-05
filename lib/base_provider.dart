import 'dart:async';
import 'package:flutter/material.dart';

enum ViewState { initial, loading, success, error }

class BaseProvider with ChangeNotifier {
  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  final StreamController<String> _eventController = StreamController<String>.broadcast();
  Stream<String> get events => _eventController.stream;

  void setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }

  void setError(String message) {
    _errorMessage = message;
    _state = ViewState.error;
    notifyListeners();
  }

  void showEvent(String message) {
    _eventController.add(message);
  }

  @override
  void dispose() {
    _eventController.close();
    super.dispose();
  }
}
