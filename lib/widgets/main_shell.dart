import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/music.dart';
import '../core/store.dart';
import '../core/theme.dart';
import 'common.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.child, required this.location});

  final Widget child;
  final String location;

  static const _tabs = ['/home', '/memories', '/letter', '/surprises'];

  @override
  Widget build(BuildContext context) {
    var index = _tabs.indexWhere(location.startsWith);
    if (index < 0) index = 0;
    return Scaffold(
      body: Column(children: [
        Expanded(child: child),
        const _MiniPlayer(),
      ]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => context.go(_tabs[i]),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Inicio'),
          NavigationDestination(
              icon: Icon(Icons.photo_library_outlined),
              selectedIcon: Icon(Icons.photo_library_rounded),
              label: 'Recuerdos'),
          NavigationDestination(
              icon: Icon(Icons.favorite_border_rounded),
              selectedIcon: Icon(Icons.favorite_rounded),
              label: 'Carta'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Sorpresas'),
        ],
      ),
    );
  }
}

/// Mini reproductor: aparece cuando ya empezó a sonar una canción.
class _MiniPlayer extends StatelessWidget {
  const _MiniPlayer();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: music,
      builder: (context, _) {
        final i = music.index;
        if (i == null || i >= store.music.length) return const SizedBox.shrink();
        final t = store.music[i];
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 8),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => context.push('/music'),
              child: Ink(
                padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7A2442), Color(0xFFB54A6A)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: heroShadow,
                ),
                child: Row(children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      width: 40,
                      height: 40,
                      child: PhotoBox(
                        path: t.cover,
                        radius: BorderRadius.circular(14),
                        colors: photoPalette(i),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(t.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(13, color: Colors.white, w: FontWeight.w600)),
                        Text(t.artist,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(11, color: Colors.white70)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: music.toggle,
                    icon: Icon(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                        color: Colors.white),
                  ),
                  IconButton(
                    onPressed: music.next,
                    icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
                  ),
                ]),
              ),
            ),
          ),
        );
      },
    );
  }
}
