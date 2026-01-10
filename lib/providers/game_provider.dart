import 'dart:async';
import 'package:flutter/foundation.dart';

class GameProvider extends ChangeNotifier {
  // Profil
  String _playerName = "Joueur";
  String get playerName => _playerName;

  // Score et clic
  int _score = 0;
  int _clickValue = 1;
  int _totalManualClicks = 0;

  // Machines auto
  int _autoClickers = 0;
  Timer? _autoClickTimer;

  int get score => _score;
  int get clickValue => _clickValue;
  int get totalManualClicks => _totalManualClicks;
  int get autoClickers => _autoClickers;

  // Economie (prix qui augmente)
  int get autoClickerCost => 10 + (_autoClickers * 5);
  int get clickUpgradeCost => 15 + ((_clickValue - 1) * 20);

  int get autoPointsPerTick => _autoClickers; // 1 machine = +1
  int get autoTickSeconds => 5;

  void setPlayerName(String name) {
    final trimmed = name.trim();
    _playerName = trimmed.isEmpty ? "Joueur" : trimmed;
    notifyListeners();
  }

  void manualClick() {
    _score += _clickValue;
    _totalManualClicks += 1;
    notifyListeners();
  }

  bool canBuyAutoClicker() => _score >= autoClickerCost;

  void buyAutoClicker() {
    if (!canBuyAutoClicker()) return;
    _score -= autoClickerCost;
    _autoClickers++;
    _startAutoClickTimer();
    notifyListeners();
  }

  bool canUpgradeClick() => _score >= clickUpgradeCost;

  void upgradeClick() {
    if (!canUpgradeClick()) return;
    _score -= clickUpgradeCost;
    _clickValue += 1;
    notifyListeners();
  }

  void _startAutoClickTimer() {
    _autoClickTimer?.cancel();
    if (_autoClickers == 0) return;

    _autoClickTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _score += _autoClickers;
      notifyListeners();
    });
  }

  void resetGame() {
    _score = 0;
    _clickValue = 1;
    _totalManualClicks = 0;
    _autoClickers = 0;

    _autoClickTimer?.cancel();
    _autoClickTimer = null;

    notifyListeners();
  }

  @override
  void dispose() {
    _autoClickTimer?.cancel();
    super.dispose();
  }
}
