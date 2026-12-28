import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:core/core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared/shared.dart';

/// Only moments worth hearing have a sound, not every tap.
enum AppSound { sent, like, added, gauge }

abstract interface class SoundPlayer {
  Future<void> play(AppSound sound);
}

class DeviceSoundPlayer implements SoundPlayer {
  AudioPlayer? _player;

  Future<AudioPlayer> _ready() async {
    final player = AudioPlayer();
    // Music goes on, and a silent phone stays silent.
    await player.setAudioContext(
      AudioContextConfig(
        focus: AudioContextConfigFocus.mixWithOthers,
        respectSilence: true,
      ).build(),
    );
    player.audioCache = AudioCache(prefix: '');
    return player;
  }

  @override
  Future<void> play(AppSound sound) async {
    // Browsers refuse sound before the first tap, and some devices have none.
    // Nothing depends on it.
    try {
      final player = _player ??= await _ready();
      await player.stop();
      await player.play(AssetSource('sounds/${sound.name}.wav'));
    } on Object {
      return;
    }
  }
}

final soundPlayerProvider = Provider<SoundPlayer>((ref) => DeviceSoundPlayer());

/// Whether the person wants sounds. A failed save does not undo the change:
/// it lasts until the app is closed.
final soundsProvider = NotifierProvider<SoundsController, bool>(
  SoundsController.new,
);

class SoundsController extends Notifier<bool> {
  static const _key = 'settings.sounds';

  @override
  bool build() => ref.watch(keyValueStoreProvider).getString(_key) != 'off';

  void play(AppSound sound) {
    unawaited(HapticFeedback.lightImpact());
    if (state) unawaited(ref.read(soundPlayerProvider).play(sound));
  }

  Future<Result<void>> turn({required bool on}) async {
    state = on;
    if (on) play(AppSound.like);
    try {
      await ref.read(keyValueStoreProvider).setString(_key, on ? 'on' : 'off');
      return const Success(null);
    } on Exception catch (error) {
      return Failed(StorageFailure(cause: error));
    }
  }
}
