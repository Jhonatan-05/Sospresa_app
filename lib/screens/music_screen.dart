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
          const AppBarX(title: 'Nuestra música', subtitle: 'La banda sonora de nosotros'),
          Expanded(
            child: store.music.isEmpty
                ? const EmptyState(
                    icon: Icons.music_note_rounded,
                    title: 'Muy pronto habrá música',
                    subtitle: 'Estamos preparando la playlist perfecta para ti.',
                  )
                : ListenableBuilder(
                    listenable: music,
                    builder: (context, _) => const _Body(),
                  ),
          ),
        ]),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final current = (music.index ?? 0).clamp(0, store.music.length - 1);
    final t = store.music[current];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF4B2440), Color(0xFF8A3A58)],
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: heroShadow,
          ),
          child: Column(children: [
            Stack(alignment: Alignment.center, children: [
              Container(
                width: 214,
                height: 214,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    Colors.white.withOpacity(.12),
                    Colors.transparent,
                  ]),
                ),
              ),
              PhotoBox(
                width: 188,
                height: 188,
                radius: BorderRadius.circular(26),
                path: t.cover,
                colors: photoPalette(current),
              ),
            ]),
            const SizedBox(height: 16),
            Text(t.title,
                textAlign: TextAlign.center,
                style: AppText.title(26, color: Colors.white, w: FontWeight.w700)),
            if (t.artist.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(t.artist,
                  style: AppText.body(12, color: Colors.white.withOpacity(.72))),
            ],
            if (t.note.isNotEmpty) ...[
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.10),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(.12)),
                ),
                child: Text(t.note,
                    textAlign: TextAlign.center,
                    style: AppText.hand(21, color: Colors.white)),
              ),
            ],
          ]),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
          decoration: cardDeco(26),
          child: Column(children: [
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
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                      overlayColor: AppColors.rose.withOpacity(.12),
                      trackHeight: 5,
                    ),
                    child: Slider(
                      value: v,
                      max: maxMs,
                      onChanged: (x) =>
                          music.player.seek(Duration(milliseconds: x.toInt())),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(_fmt(pos), style: AppText.body(11, color: AppColors.mute)),
                      Text(_fmt(dur), style: AppText.body(11, color: AppColors.mute)),
                    ]),
                  ),
                ]);
              },
            ),
            const SizedBox(height: 2),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton(
                iconSize: 36,
                color: AppColors.deep,
                onPressed: music.previous,
                icon: const Icon(Icons.skip_previous_rounded),
              ),
              const SizedBox(width: 14),
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  gradient: romanticGradient(),
                  shape: BoxShape.circle,
                  boxShadow: heroShadow,
                ),
                child: IconButton(
                  iconSize: 38,
                  color: Colors.white,
                  onPressed: music.toggle,
                  icon: Icon(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded),
                ),
              ),
              const SizedBox(width: 14),
              IconButton(
                iconSize: 36,
                color: AppColors.deep,
                onPressed: music.next,
                icon: const Icon(Icons.skip_next_rounded),
              ),
            ]),
            const SizedBox(height: 10),
          ]),
        ),
        if (music.error != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(music.error!,
                textAlign: TextAlign.center,
                style: AppText.body(12, color: AppColors.rose)),
          ),
        const SizedBox(height: 22),
        Row(children: [
          Text('Nuestra playlist', style: AppText.title(20)),
          const Spacer(),
          Text('${store.music.length} canciones',
              style: AppText.body(12, color: AppColors.mute, w: FontWeight.w500)),
        ]),
        const SizedBox(height: 10),
        for (var i = 0; i < store.music.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _TrackTile(
              index: i,
              active: music.index == i,
              playing: music.playing,
              onTap: () => music.play(i),
            ),
          ),
      ],
    );
  }
}

class _TrackTile extends StatelessWidget {
  const _TrackTile({
    required this.index,
    required this.active,
    required this.playing,
    required this.onTap,
  });
  final int index;
  final bool active;
  final bool playing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = store.music[index];
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: active ? AppColors.blush : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: active ? AppColors.rose.withOpacity(.35) : AppColors.line.withOpacity(.6),
            ),
          ),
          child: Row(children: [
            PhotoBox(
              width: 52,
              height: 52,
              radius: BorderRadius.circular(14),
              path: t.cover,
              colors: photoPalette(index),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(14,
                        color: active ? AppColors.rose : AppColors.ink,
                        w: FontWeight.w600)),
                Text(t.artist.isEmpty ? 'Nuestra canción' : t.artist,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(11, color: AppColors.mute)),
              ]),
            ),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: active ? AppColors.rose : AppColors.blush,
                shape: BoxShape.circle,
              ),
              child: Icon(
                active && playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                size: 20,
                color: active ? Colors.white : AppColors.rose,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
