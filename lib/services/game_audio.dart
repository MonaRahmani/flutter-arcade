import 'package:audioplayers/audioplayers.dart';

class GameAudio {
  final AudioPlayer _music = AudioPlayer();
  final AudioPlayer _effect = AudioPlayer();
  bool _muted = false;

  bool get muted => _muted;

  Future<void> startMusic() async {
    await _music.setReleaseMode(ReleaseMode.loop);
    await _music.setVolume(0.25);
    await _music.play(AssetSource('audio/game_loop.wav'));
  }

  Future<void> setMuted(bool muted) async {
    _muted = muted;
    await _music.setVolume(muted ? 0 : 0.25);
    await _effect.setVolume(muted ? 0 : 0.8);
  }

  Future<void> playWin() => _playEffect('audio/win.wav');

  Future<void> playLose() => _playEffect('audio/lose.wav');

  Future<void> _playEffect(String asset) async {
    await _effect.stop();
    await _effect.play(AssetSource(asset), volume: _muted ? 0 : 0.8);
  }

  Future<void> dispose() async {
    await _music.dispose();
    await _effect.dispose();
  }
}
