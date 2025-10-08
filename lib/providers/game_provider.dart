import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import '../models/game_item.dart';

class GameProvider with ChangeNotifier {
  final List<GameItem> _items = [];
  bool _isGameWon = false;
  final AudioPlayer _bgPlayer = AudioPlayer();
  final AudioPlayer _effectPlayer = AudioPlayer();

  List<GameItem> get items => _items;
  bool get isGameWon => _isGameWon;

  GameProvider() {
    _initializeItems();
    _playBackgroundMusic();
  }

  void _initializeItems() {
    final random = Random();
    _items.addAll([
      GameItem(
        imagePath: 'assets/images/ghost.png',
        position: Offset(random.nextDouble() * 300, random.nextDouble() * 500),
      ),
      GameItem(
        imagePath: 'assets/images/pumpkin.png',
        position: Offset(random.nextDouble() * 300, random.nextDouble() * 500),
      ),
      GameItem(
        imagePath: 'assets/images/bat.png',
        position: Offset(random.nextDouble() * 300, random.nextDouble() * 500),
      ),
      GameItem(
        imagePath: 'assets/images/correct_item.png',
        isCorrect: true,
        position: Offset(random.nextDouble() * 300, random.nextDouble() * 500),
      ),
    ]);
    notifyListeners();
  }

  void _playBackgroundMusic() async {
    await _bgPlayer.setSource(AssetSource('audio/spooky_background.mp3'));
    await _bgPlayer.setReleaseMode(ReleaseMode.loop);
    await _bgPlayer.resume();
  }

  void handleTap(GameItem item) async {
    if (item.isCorrect) {
      _isGameWon = true;
      await _effectPlayer.play(AssetSource('audio/success.mp3'));
      notifyListeners();
    } else {
      await _effectPlayer.play(AssetSource('audio/jumpscare.mp3'));
    }
  }

  void resetGame() {
    _items.clear();
    _isGameWon = false;
    _initializeItems();
    notifyListeners();
  }

  @override
  void dispose() {
    _bgPlayer.dispose();
    _effectPlayer.dispose();
    super.dispose();
  }
}