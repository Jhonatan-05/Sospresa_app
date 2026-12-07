import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../core/util.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hola, mi vida',
                        style: AppText.body(13, color: AppColors.mute)),
                    Text(store.herName, style: AppText.title(28)),
                  ],
                ),
                PhotoBox(
                  width: 48,
                  height: 48,
                  radius: BorderRadius.circular(24),
                  path: store.photos.isEmpty ? null : store.photos.first.file,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _CounterCard(),
            const SizedBox(height: 22),
            Text('Explora tu sorpresa', style: AppText.title(20)),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                _FeatureCard(Icons.image_outlined, 'Fotos',
                    '${store.photos.length} recuerdos', () => context.go('/gallery')),
                _FeatureCard(Icons.mail_outline, 'Carta', 'Escrita para ti',
                    () => context.go('/letter')),
                _FeatureCard(Icons.help_outline, 'Preguntas',
                    '¿Cuánto me conoces?', () => context.go('/quiz')),
                _FeatureCard(Icons.music_note_outlined, 'Música',
                    '${store.music.length} canciones', () => context.push('/music')),
              ],
            ),
            const SizedBox(height: 22),
            Text('Más sorpresas', style: AppText.title(20)),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _MiniChip(Icons.schedule, 'Historia', () => context.push('/timeline')),
              _MiniChip(Icons.card_giftcard, 'Cupones', () => context.push('/coupons')),
            ]),
          ],
        ),
      ),
    );
  }
}

class _CounterCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF27A9B), AppColors.deep],
          ),
        ),
        child: Stack(children: [
          Positioned(
            right: -10,
            top: -10,
            child: Icon(Icons.favorite_border,
                size: 130, color: Colors.white.withOpacity(.18)),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Juntos desde hace',
                style: AppText.body(13, color: Colors.white70)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('${store.daysTogether}',
                    style: AppText.title(56, color: Colors.white, w: FontWeight.w700)),
                const SizedBox(width: 8),
                Text('días de amor',
                    style: AppText.body(16, color: Colors.white, w: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.2),
                  borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.calendar_today, size: 14, color: Colors.white),
                const SizedBox(width: 6),
                Text('Aniversario · ${formatShort(store.startDate)}',
                    style: AppText.body(12, color: Colors.white, w: FontWeight.w500)),
              ]),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard(this.icon, this.title, this.sub, this.onTap);
  final IconData icon;
  final String title, sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.transparent,
        child: Ink(
          decoration: cardDeco(),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                        color: AppColors.blush, shape: BoxShape.circle),
                    child: Icon(icon, size: 20, color: AppColors.rose),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: AppText.body(15, w: FontWeight.w600)),
                    Text(sub,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body(12, color: AppColors.mute)),
                  ]),
                ],
              ),
            ),
          ),
        ),
      );
}

class _MiniChip extends StatelessWidget {
  const _MiniChip(this.icon, this.label, this.onTap);
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
              color: AppColors.blush, borderRadius: BorderRadius.circular(20)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: AppColors.rose),
            const SizedBox(width: 6),
            Text(label,
                style: AppText.body(13, color: AppColors.deep, w: FontWeight.w500)),
          ]),
        ),
      );
}
