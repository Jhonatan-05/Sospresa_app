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

  static const _tabs = ['/home', '/gallery', '/letter', '/quiz', '/more'];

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
              selectedIcon: Icon(Icons.home),
              label: 'Inicio'),
          NavigationDestination(
              icon: Icon(Icons.image_outlined),
              selectedIcon: Icon(Icons.image),
              label: 'Fotos'),
          NavigationDestination(
              icon: Icon(Icons.mail_outline),
              selectedIcon: Icon(Icons.mail),
              label: 'Carta'),
          NavigationDestination(
              icon: Icon(Icons.help_outline),
              selectedIcon: Icon(Icons.help),
              label: 'Preguntas'),
          NavigationDestination(
              icon: Icon(Icons.card_giftcard_outlined),
              selectedIcon: Icon(Icons.card_giftcard),
              label: 'Más'),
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
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => context.push('/music'),
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
              decoration: cardDeco(18),
              child: Row(children: [
                const Icon(Icons.music_note, color: AppColors.rose, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body(13, w: FontWeight.w600)),
                ),
                IconButton(
                    onPressed: music.toggle,
                    icon: Icon(music.playing ? Icons.pause : Icons.play_arrow,
                        color: AppColors.rose)),
                IconButton(
                    onPressed: music.next,
                    icon: const Icon(Icons.skip_next, color: AppColors.deep)),
              ]),
            ),
          ),
        );
      },
    );
  }
}
