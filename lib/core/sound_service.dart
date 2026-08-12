import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'settings_service.dart';

class SoundService {
  static final _correctPlayer = AudioPlayer();
  static final _wrongPlayer = AudioPlayer();
  static final _popPlayer = AudioPlayer();

  static SettingsService? _settings;

  static void init(SettingsService settings) {
    _settings = settings;
  }

  static Future<void> playCorrect() async {
    if (_settings != null && !_settings!.soundEnabled) return;
    if (_settings != null && _settings!.hapticsEnabled) {
      HapticFeedback.lightImpact();
    }
    await _correctPlayer.stop();
    await _correctPlayer.play(AssetSource('sounds/correct.mp3'));
  }

  static Future<void> playWrong() async {
    if (_settings != null && !_settings!.soundEnabled) return;
    if (_settings != null && _settings!.hapticsEnabled) {
      HapticFeedback.heavyImpact();
    }
    await _wrongPlayer.stop();
    await _wrongPlayer.play(AssetSource('sounds/wrong.mp3'));
  }

  static Future<void> playPop() async {
    if (_settings != null && !_settings!.soundEnabled) return;
    await _popPlayer.stop();
    await _popPlayer.play(AssetSource('sounds/pop.mp3'));
  }

  static void dispose() {
    _correctPlayer.dispose();
    _wrongPlayer.dispose();
    _popPlayer.dispose();
  }
}
