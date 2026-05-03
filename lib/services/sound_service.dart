import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SoundService {
  static final SoundService _instance = SoundService._internal();
  late AudioPlayer _musicPlayer;
  late AudioPlayer _sfxPlayer;
  bool _soundEnabled = true;
  bool _musicEnabled = true;
  double _volume = 0.7;

  factory SoundService() {
    return _instance;
  }

  SoundService._internal() {
    _musicPlayer = AudioPlayer();
    _sfxPlayer = AudioPlayer();
  }

  Future<void> preloadSounds() async {
    final prefs = await SharedPreferences.getInstance();
    _soundEnabled = prefs.getBool('sound_enabled') ?? true;
    _musicEnabled = prefs.getBool('music_enabled') ?? true;
    _volume = prefs.getDouble('volume') ?? 0.7;

    try {
      // Preload common sounds
      await _sfxPlayer.setSourceAsset('sounds/match.wav');
      await _sfxPlayer.setSourceAsset('sounds/combo.wav');
      await _sfxPlayer.setSourceAsset('sounds/level_complete.wav');
      await _sfxPlayer.setSourceAsset('sounds/level_fail.wav');
      await _sfxPlayer.setSourceAsset('sounds/button_click.wav');
    } catch (e) {
      print('Error preloading sounds: $e');
    }
  }

  Future<void> playSound(String soundName) async {
    if (!_soundEnabled) return;

    try {
      await _sfxPlayer.play(
        AssetSource('sounds/$soundName.wav'),
        volume: _volume,
      );
    } catch (e) {
      print('Error playing sound: $e');
    }
  }

  Future<void> playMusic(String musicName) async {
    if (!_musicEnabled) return;

    try {
      await _musicPlayer.play(
        AssetSource('sounds/$musicName.wav'),
        volume: _volume * 0.5,
      );
      // Loop music
      await _musicPlayer.setReleaseMode(ReleaseMode.loop);
    } catch (e) {
      print('Error playing music: $e');
    }
  }

  Future<void> stopMusic() async {
    await _musicPlayer.stop();
  }

  Future<void> setSoundEnabled(bool enabled) async {
    _soundEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound_enabled', enabled);
  }

  Future<void> setMusicEnabled(bool enabled) async {
    _musicEnabled = enabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('music_enabled', enabled);

    if (!enabled) {
      await stopMusic();
    }
  }

  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 1.0);
    await _musicPlayer.setVolume(_volume * 0.5);
    await _sfxPlayer.setVolume(_volume);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('volume', _volume);
  }

  bool get isSoundEnabled => _soundEnabled;
  bool get isMusicEnabled => _musicEnabled;
  double get volume => _volume;
}
