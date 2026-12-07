import 'package:flutter/material.dart';

import '../core/music.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

String _fmt(Duration d) =>
    '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          const AppBarX(title: 'Nuestra música'),
          Expanded(
            child: store.music.isEmpty
                ? Center(
                    child: Text('Pronto habrá música para ti 💗',
                        style: AppText.body(14, color: AppColors.mute)))
                : ListenableBuilder(
                    listenable: music,
                    builder: (context, _) => _Body(),
                  ),
          ),
        ]),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final current = (music.index ?? 0).clamp(0, store.music.length - 1);
    final t = store.music[current];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: cardDeco(28),
          child: Column(children: [
            PhotoBox(
                width: 190,
                height: 190,
                radius: BorderRadius.circular(28),
                path: t.cover,
                colors: const [Color(0xFFC9B6F2), Color(0xFF8E6BD1)]),
            const SizedBox(height: 16),
            Text(t.title, textAlign: TextAlign.center, style: AppText.title(24)),
            if (t.artist.isNotEmpty)
              Text(t.artist, style: AppText.body(13, color: AppColors.mute)),
            if (t.note.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: AppColors.blush, borderRadius: BorderRadius.circular(16)),
                child: Text(t.note,
                    textAlign: TextAlign.center,
                    style: AppText.hand(20, color: AppColors.deep)),
              ),
            ],
          ]),
        ),
        const SizedBox(height: 12),
        StreamBuilder<Duration>(
          stream: music.player.positionStream,
          builder: (context, snap) {
            final dur = music.player.duration ?? Duration.zero;
            final pos = snap.data ?? Duration.zero;
            final maxMs = dur.inMilliseconds <= 0 ? 1.0 : dur.inMilliseconds.toDouble();
            final v = pos.inMilliseconds.toDouble().clamp(0.0, maxMs).toDouble();
            return Column(children: [
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                    activeTrackColor: AppColors.rose,
                    inactiveTrackColor: AppColors.blush,
                    thumbColor: AppColors.rose,
                    trackHeight: 4),
                child: Slider(
                    value: v,
                    max: maxMs,
                    onChanged: (x) =>
                        music.player.seek(Duration(milliseconds: x.toInt()))),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(_fmt(pos), style: AppText.body(12, color: AppColors.mute)),
                  Text(_fmt(dur), style: AppText.body(12, color: AppColors.mute)),
                ]),
              ),
            ]);
          },
        ),
        const SizedBox(height: 4),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          IconButton(
              iconSize: 38,
              color: AppColors.deep,
              onPressed: music.previous,
              icon: const Icon(Icons.skip_previous_rounded)),
          const SizedBox(width: 12),
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
                color: AppColors.rose, shape: BoxShape.circle, boxShadow: softShadow),
            child: IconButton(
                iconSize: 38,
                color: Colors.white,
                onPressed: music.toggle,
                icon: Icon(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded)),
          ),
          const SizedBox(width: 12),
          IconButton(
              iconSize: 38,
              color: AppColors.deep,
              onPressed: music.next,
              icon: const Icon(Icons.skip_next_rounded)),
        ]),
        if (music.error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(music.error!,
                textAlign: TextAlign.center,
                style: AppText.body(12, color: Colors.red)),
          ),
        const SizedBox(height: 20),
        Text('Nuestra playlist', style: AppText.title(18)),
        const SizedBox(height: 10),
        for (var i = 0; i < store.music.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: cardDeco(18),
            child: ListTile(
              onTap: () => music.play(i),
              leading: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                    color: AppColors.blush, shape: BoxShape.circle),
                child: Icon(
                    music.index == i && music.playing ? Icons.equalizer : Icons.music_note,
                    size: 20,
                    color: AppColors.rose),
              ),
              title: Text(store.music[i].title,
                  style: AppText.body(14,
                      color: music.index == i ? AppColors.rose : AppColors.ink,
                      w: FontWeight.w600)),
              subtitle: store.music[i].artist.isEmpty
                  ? null
                  : Text(store.music[i].artist,
                      style: AppText.body(12, color: AppColors.mute)),
            ),
          ),
      ],
    );
  }
}
