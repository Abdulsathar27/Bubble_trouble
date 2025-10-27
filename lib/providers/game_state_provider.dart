import 'package:flutter/foundation.dart';

class GameStateProvider extends ChangeNotifier {
  int score = 0;
  bool isGameOver = false;

  void incrementScore(int value) {
    score += value;
    notifyListeners();
  }

  void gameOver() {
    isGameOver = true;
    notifyListeners();
  }

  void reset() {
    score = 0;
    isGameOver = false;
    notifyListeners();
  }
}
