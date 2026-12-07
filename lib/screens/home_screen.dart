import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/music.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../core/util.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) {
        final photos = store.photos;
        final featured = photos.isEmpty ? null : photos[store.daysTogether.abs() % photos.length];
        final canPlay = store.music.isNotEmpty;
        return SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                sliver: SliverToBoxAdapter(
                  child: Reveal(
                    child: Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Hola, mi vida', style: AppText.body(13, color: AppColors.mute)),
                          const SizedBox(height: 2),
                          Text(store.herName, style: AppText.title(30)),
                        ]),
                      ),
                      GestureDetector(
                        onTap: () => context.go('/memories'),
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.blush2, width: 2),
                          ),
                          child: PhotoBox(
                            width: 50,
                            height: 50,
                            radius: BorderRadius.circular(25),
                            path: store.photos.isEmpty ? null : store.photos.first.file,
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                sliver: SliverToBoxAdapter(child: Reveal(delay: 80, child: _LoveCounter())),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Reveal(
                    delay: 140,
                    child: Row(children: [
                      Expanded(
                        child: _MiniAction(
                          icon: Icons.play_circle_fill_rounded,
                          title: canPlay ? 'Nuestra música' : 'Música pronto',
                          subtitle: canPlay
                              ? (music.index != null ? store.music[music.index!].title : '${store.music.length} canciones')
                              : 'Estamos preparando algo',
                          color: AppColors.deep,
                          onTap: canPlay ? () => context.push('/music') : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _MiniAction(
                          icon: Icons.auto_awesome,
                          title: 'Sorpresas',
                          subtitle: '${store.coupons.length - store.redeemedCount} por descubrir',
                          color: AppColors.gold,
                          onTap: () => context.go('/surprises'),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
              const SliverPadding(
                padding: EdgeInsets.only(top: 26),
                sliver: SliverToBoxAdapter(
                  child: SectionTitle('Tu universo', subtitle: 'Todo lo que guardé para ti'),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.02,
                  ),
                  delegate: SliverChildListDelegate([
                    _WorldCard(
                      title: 'Recuerdos',
                      subtitle: '${photos.length} fotos',
                      icon: Icons.photo_library_rounded,
                      colors: const [Color(0xFFFFD5E0), Color(0xFFF5A8BD)],
                      onTap: () => context.go('/memories'),
                    ),
                    _WorldCard(
                      title: 'Nuestra historia',
                      subtitle: '${store.timeline.length} momentos',
                      icon: Icons.auto_stories_rounded,
                      colors: const [Color(0xFFFFE7C6), Color(0xFFF0C27D)],
                      onTap: () => context.push('/timeline'),
                    ),
                    _WorldCard(
                      title: 'Cupones',
                      subtitle: '${store.redeemedCount} canjeados',
                      icon: Icons.card_giftcard_rounded,
                      colors: const [Color(0xFFE5DBFF), Color(0xFFC0A8F5)],
                      onTap: () => context.push('/coupons'),
                    ),
                    _WorldCard(
                      title: 'Preguntas',
                      subtitle: store.hasBestQuiz ? 'Récord ${store.bestQuizScore}/${store.bestQuizTotal}' : '${store.questions.length} preguntas',
                      icon: Icons.psychology_alt_rounded,
                      colors: const [Color(0xFFD6EFEA), Color(0xFF9DD8CD)],
                      onTap: () => context.push('/quiz/play'),
                    ),
                  ]),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: Row(children: [
                    Text('Recuerdo destacado', style: AppText.title(22)),
                    const Spacer(),
                    if (featured != null)
                      TextButton(
                        onPressed: () => context.go('/memories'),
                        child: Text('Ver todos', style: AppText.body(12, color: AppColors.rose, w: FontWeight.w600)),
                      ),
                  ]),
                ),
              ),
              if (featured != null)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverToBoxAdapter(
                    child: Reveal(
                      delay: 220,
                      child: GestureDetector(
                        onTap: () => context.go('/memories'),
                        child: Container(
                          height: 210,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: heroShadow,
                          ),
                          child: PhotoBox(
                            path: featured.file,
                            radius: BorderRadius.circular(28),
                            fit: BoxFit.cover,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black.withOpacity(.55)],
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Un momento nuestro',
                                        style: AppText.body(11, color: Colors.white70, w: FontWeight.w600)
                                            .copyWith(letterSpacing: 1.2)),
                                    const SizedBox(height: 4),
                                    Text(featured.caption,
                                        style: AppText.title(26, color: Colors.white)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              const SliverPadding(padding: EdgeInsets.only(bottom: 32)),
            ],
          ),
        );
      },
    );
  }
}

class _LoveCounter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      decoration: BoxDecoration(
        gradient: romanticGradient(deep: true),
        borderRadius: BorderRadius.circular(28),
        boxShadow: heroShadow,
      ),
      child: Stack(children: [
        Positioned(
          right: -18,
          top: -22,
          child: Icon(Icons.favorite_rounded, size: 130, color: Colors.white.withOpacity(.10)),
        ),
        Positioned(
          right: 42,
          bottom: -30,
          child: Icon(Icons.favorite_rounded, size: 70, color: Colors.white.withOpacity(.07)),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.16),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.calendar_month_rounded, size: 13, color: Colors.white),
                const SizedBox(width: 6),
                Text('Juntos desde ${formatShort(store.startDate)}',
                    style: AppText.body(11, color: Colors.white, w: FontWeight.w500)),
              ]),
            ),
          ]),
          const SizedBox(height: 14),
          Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
            Text('${store.daysTogether}',
                style: AppText.title(58, color: Colors.white, w: FontWeight.w700, height: .95)),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(daysLabel(store.daysTogether),
                  style: AppText.body(15, color: Colors.white.withOpacity(.92), w: FontWeight.w500)),
            ),
          ]),
          const SizedBox(height: 4),
          Text('Y contando cada uno a tu lado.',
              style: AppText.body(12, color: Colors.white.withOpacity(.78))),
        ]),
      ]),
    );
  }
}

class _MiniAction extends StatelessWidget {
  const _MiniAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.onTap,
  });
  final IconData icon;
  final String title, subtitle;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: cardDeco(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: color.withOpacity(.12), shape: BoxShape.circle),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(height: 10),
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: AppText.body(13, w: FontWeight.w600)),
            const SizedBox(height: 1),
            Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: AppText.body(11, color: AppColors.mute)),
          ]),
        ),
      ),
    );
  }
}

class _WorldCard extends StatelessWidget {
  const _WorldCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
    required this.onTap,
  });
  final String title, subtitle;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(color: Color(0x1A7A2442), blurRadius: 18, offset: Offset(0, 8)),
            ],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: Colors.white.withOpacity(.55), shape: BoxShape.circle),
              child: Icon(icon, size: 21, color: AppColors.deep),
            ),
            const Spacer(),
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: AppText.body(15, color: AppColors.deep, w: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: AppText.body(11, color: AppColors.deep.withOpacity(.72), w: FontWeight.w500)),
          ]),
        ),
      ),
    );
  }
}
