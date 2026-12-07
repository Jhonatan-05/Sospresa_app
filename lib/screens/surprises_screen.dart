import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/music.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

class SurprisesScreen extends StatelessWidget {
  const SurprisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            const AppBarX(
              title: 'Sorpresas para ti',
              subtitle: 'Elige lo que quieras disfrutar hoy',
              showBack: false,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Reveal(
                child: _QuizCard(
                  best: store.hasBestQuiz ? '${store.bestQuizScore}/${store.bestQuizTotal}' : null,
                  total: store.questions.length,
                  onPlay: store.questions.isEmpty ? null : () => context.push('/quiz/play'),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Reveal(
                delay: 80,
                child: _CouponHighlight(
                  pending: store.coupons.length - store.redeemedCount,
                  redeemed: store.redeemedCount,
                  total: store.coupons.length,
                  onTap: () => context.push('/coupons'),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Reveal(
                delay: 140,
                child: _MusicCard(
                  hasMusic: store.music.isNotEmpty,
                  current: music.index != null && music.index! < store.music.length
                      ? store.music[music.index!]
                      : (store.music.isEmpty ? null : store.music.first),
                  onTap: store.music.isEmpty ? null : () => context.push('/music'),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Row(children: [
                Expanded(
                  child: _SmallShortcut(
                    icon: Icons.auto_stories_rounded,
                    label: 'Nuestra historia',
                    onTap: () => context.go('/memories'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _SmallShortcut(
                    icon: Icons.mail_rounded,
                    label: 'Leer mi carta',
                    onTap: () => context.go('/letter'),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizCard extends StatelessWidget {
  const _QuizCard({this.best, required this.total, this.onPlay});
  final String? best;
  final int total;
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7A2442), Color(0xFFB44E6D)],
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: heroShadow,
      ),
      child: Stack(children: [
        Positioned(
          right: -22,
          top: -18,
          child: Icon(Icons.psychology_alt_rounded, size: 120, color: Colors.white.withOpacity(.10)),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SoftPill(icon: Icons.auto_awesome, label: 'Juego', color: Colors.white),
          const SizedBox(height: 14),
          Text('¿Cuánto me conoces?',
              style: AppText.title(28, color: Colors.white, w: FontWeight.w700)),
          const SizedBox(height: 6),
          Text(
            total == 0
                ? 'Muy pronto habrá preguntas para ti.'
                : '$total preguntas con cariño. Si aciertas, hay premio.',
            style: AppText.body(13, color: Colors.white.withOpacity(.85), height: 1.5),
          ),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: FilledButton(
                  onPressed: onPlay,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.deep,
                    shape: const StadiumBorder(),
                  ),
                  child: Text('Comenzar ahora',
                      style: AppText.body(14, color: AppColors.deep, w: FontWeight.w700)),
                ),
              ),
            ),
            if (best != null) ...[
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.14),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(.18)),
                ),
                child: Column(children: [
                  Text('Récord', style: AppText.body(10, color: Colors.white70)),
                  Text(best!, style: AppText.body(16, color: Colors.white, w: FontWeight.w700)),
                ]),
              ),
            ],
          ]),
        ]),
      ]),
    );
  }
}

class _CouponHighlight extends StatelessWidget {
  const _CouponHighlight({
    required this.pending,
    required this.redeemed,
    required this.total,
    required this.onTap,
  });
  final int pending, redeemed, total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFFFFF3D9), Color(0xFFF8DDAB)],
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: const [
              BoxShadow(color: Color(0x1A7A2442), blurRadius: 20, offset: Offset(0, 10)),
            ],
          ),
          child: Row(children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.65),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.card_giftcard_rounded, color: Color(0xFF9A6419), size: 30),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Cupones de amor', style: AppText.title(21, color: const Color(0xFF6E4510))),
                const SizedBox(height: 3),
                Text(
                  pending > 0
                      ? '$pending disponibles para canjear'
                      : '¡Los canjeaste todos! Puedes repetir',
                  style: AppText.body(12, color: const Color(0xFF7B5A2A), w: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : redeemed / total,
                    minHeight: 8,
                    color: const Color(0xFFB57A22),
                    backgroundColor: Colors.white.withOpacity(.6),
                  ),
                ),
              ]),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF9A6419)),
          ]),
        ),
      ),
    );
  }
}

class _MusicCard extends StatelessWidget {
  const _MusicCard({required this.hasMusic, this.current, this.onTap});
  final bool hasMusic;
  final Track? current;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: cardDeco(26),
          child: Row(children: [
            PhotoBox(
              width: 68,
              height: 68,
              radius: BorderRadius.circular(18),
              path: current?.cover,
              colors: const [Color(0xFFD8D1FF), Color(0xFF8D7AE6)],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Nuestra banda sonora',
                    style: AppText.body(11, color: AppColors.rose, w: FontWeight.w700)
                        .copyWith(letterSpacing: .6)),
                const SizedBox(height: 2),
                Text(hasMusic ? (current?.title ?? 'Música') : 'Muy pronto',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.title(19)),
                Text(
                  hasMusic ? (current?.artist ?? 'Canciones para ti') : 'Estamos preparando algo especial.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(12, color: AppColors.mute),
                ),
              ]),
            ),
            if (hasMusic)
              Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(color: AppColors.blush, shape: BoxShape.circle),
                child: Icon(music.playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: AppColors.rose),
              ),
          ]),
        ),
      ),
    );
  }
}

class _SmallShortcut extends StatelessWidget {
  const _SmallShortcut({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: cardDeco(20),
          child: Column(children: [
            Icon(icon, color: AppColors.rose, size: 24),
            const SizedBox(height: 8),
            Text(label, style: AppText.body(12, w: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}
