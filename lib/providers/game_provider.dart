import 'dart:async';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  int _score = 0;
  int _autoClickers = 0;
  int _clickValue = 1;

  Timer? _autoClickTimer;

  int get score => _score;
  int get autoClickers => _autoClickers;
  int get clickValue => _clickValue;

  void manualClick() {
    _score += _clickValue;
    notifyListeners();
  }

  bool canBuyAutoClicker() {
    return _score >= 10; // prix de la machine
  }

  void buyAutoClicker() {
    if (!canBuyAutoClicker()) return;
    _score -= 10;
    _autoClickers++;
    _startAutoClickTimer();
    notifyListeners();
  }

  void _startAutoClickTimer() {
    _autoClickTimer?.cancel();
    if (_autoClickers == 0) return;

    _autoClickTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      _score += _autoClickers;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _autoClickTimer?.cancel();
    super.dispose();
  }
}
