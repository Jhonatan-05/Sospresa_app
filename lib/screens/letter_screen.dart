import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Carta de solo lectura (el texto está en assets/content.json).
class LetterScreen extends StatelessWidget {
  const LetterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            const AppBarX(
              title: 'Mi carta para ti',
              subtitle: 'Escrita con el corazón',
              showBack: false,
              action: Icon(Icons.favorite_rounded, color: AppColors.rose),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Reveal(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.paper,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFFF2E2CE)),
                    boxShadow: heroShadow,
                  ),
                  child: Stack(children: [
                    Positioned(
                      top: -30,
                      right: -30,
                      child: Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          color: AppColors.blush.withOpacity(.55),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 26, 24, 26),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.blush,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(mainAxisSize: MainAxisSize.min, children: [
                              const Icon(Icons.favorite, size: 12, color: AppColors.rose),
                              const SizedBox(width: 5),
                              Text('Para ${store.letterTo}',
                                  style: AppText.body(11, color: AppColors.deep, w: FontWeight.w600)),
                            ]),
                          ),
                          const Spacer(),
                          Transform.rotate(
                            angle: -.2,
                            child: const Icon(Icons.auto_awesome, color: AppColors.gold, size: 26),
                          ),
                        ]),
                        const SizedBox(height: 20),
                        Text('${store.letterTo},',
                            style: AppText.hand(38, color: AppColors.deep, w: FontWeight.w700)),
                        const SizedBox(height: 10),
                        ..._paragraphs(store.letterBody).map((p) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Text(
                                p,
                                style: letterStyle(store.letterFont, 21,
                                    letterColors[store.letterColor.clamp(0, 2)]),
                              ),
                            )),
                        const SizedBox(height: 8),
                        Container(height: 1, color: const Color(0xFFF1E2D0)),
                        const SizedBox(height: 14),
                        Text('Con todo mi amor,', style: AppText.hand(22, color: AppColors.ink)),
                        const SizedBox(height: 2),
                        Text(store.yourName, style: AppText.signature(42)),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Reveal(
                delay: 100,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: cardDeco(22),
                  child: Row(children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: romanticGradient(),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.music_note_rounded, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Acompáñala con música',
                            style: AppText.body(14, w: FontWeight.w600)),
                        Text('Nuestra banda sonora te espera.',
                            style: AppText.body(12, color: AppColors.mute)),
                      ]),
                    ),
                    TextButton(
                      onPressed: () => context.push('/music'),
                      child: Text('Abrir', style: AppText.body(13, color: AppColors.rose, w: FontWeight.w700)),
                    ),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _paragraphs(String body) {
    final parts = body.split(RegExp(r'\n\s*\n')).where((p) => p.trim().isNotEmpty).toList();
    if (parts.isEmpty) return [body];
    return parts;
  }
}
