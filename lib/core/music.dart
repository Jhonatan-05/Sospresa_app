import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import 'store.dart';

/// Reproductor global: la música sigue sonando mientras ella navega por la app.
class MusicController extends ChangeNotifier {
  final AudioPlayer player = AudioPlayer();
  int? index;
  String? error;
  bool _ready = false;

  void init() {
    if (_ready) return;
    _ready = true;
    player.playerStateStream.listen((s) {
      if (s.processingState == ProcessingState.completed) {
        next();
      } else {
        notifyListeners();
      }
    });
  }

  bool get playing => player.playing;

  Future<void> play(int i) async {
    if (store.music.isEmpty) return;
    index = i;
    error = null;
    notifyListeners();
    try {
      await player.setAsset(store.music[i].file);
      player.play();
    } catch (_) {
      error = 'No encontré esta canción. Revisa assets/music y content.json.';
      notifyListeners();
    }
  }

  Future<void> toggle() async {
    if (index == null) {
      await play(0);
    } else if (player.playing) {
      await player.pause();
    } else {
      player.play();
    }
  }

  Future<void> next() async {
    if (store.music.isEmpty) return;
    await play(((index ?? -1) + 1) % store.music.length);
  }

  Future<void> previous() async {
    if (store.music.isEmpty) return;
    if (player.position > const Duration(seconds: 3)) {
      await player.seek(Duration.zero);
      return;
    }
    final i = ((index ?? 0) - 1) % store.music.length;
    await play(i < 0 ? store.music.length - 1 : i);
  }
}

final music = MusicController();
