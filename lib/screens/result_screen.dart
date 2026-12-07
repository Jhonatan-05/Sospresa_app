import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme.dart';
import '../widgets/common.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.score, required this.total});
  final int score, total;

  static const _confetti = [
    [-.85, -.7, 10.0, AppColors.rose],
    [.8, -.8, 12.0, AppColors.gold],
    [-.6, -.35, 8.0, Color(0xFFC9B6F2)],
    [.7, -.4, 10.0, AppColors.rose],
    [.9, .0, 8.0, Color(0xFF8E6BD1)],
    [-.9, .05, 12.0, AppColors.gold],
    [-.1, -.9, 8.0, Color(0xFFF58BA8)],
    [.1, -.55, 10.0, Color(0xFFA8DADC)],
    [-.8, .6, 10.0, AppColors.rose],
    [.85, .65, 12.0, Color(0xFFC9B6F2)],
  ];

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : score / total;
    final title = ratio == 1
        ? '¡Lo sabes todo\nde nosotros!'
        : ratio >= .5
            ? '¡Casi perfecto,\nmi amor!'
            : '¡Hay que seguir\nconociéndonos!';
    final stars = (ratio * 5).round();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.bg, AppColors.blush]),
        ),
        child: Stack(children: [
          for (final c in _confetti)
            Align(
              alignment: Alignment(c[0] as double, c[1] as double),
              child: Container(
                width: c[2] as double,
                height: c[2] as double,
                decoration: BoxDecoration(color: c[3] as Color, shape: BoxShape.circle),
              ),
            ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: softShadow,
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFF58BA8), Color(0xFFC44569)]),
                  ),
                  child: const Icon(Icons.favorite, size: 72, color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(title,
                    textAlign: TextAlign.center,
                    style: AppText.title(34, color: AppColors.deep, w: FontWeight.w700)
                        .copyWith(height: 1.25)),
                const SizedBox(height: 10),
                Text('Respondiste $score de $total preguntas correctamente',
                    textAlign: TextAlign.center,
                    style: AppText.body(14, color: AppColors.mute)),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (var i = 0; i < 5; i++)
                    Icon(i < stars ? Icons.star : Icons.star_border,
                        size: 32, color: AppColors.gold),
                ]),
                const SizedBox(height: 22),
                InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () => context.go('/letter'),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: cardDeco(),
                    child: Row(children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                              colors: [Color(0xFFF58BA8), AppColors.rose]),
                        ),
                        child: const Icon(Icons.card_giftcard, color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Tu premio te espera',
                              style: AppText.body(15, w: FontWeight.w600)),
                          Text('Abre tu carta sorpresa',
                              style: AppText.body(13, color: AppColors.mute)),
                        ]),
                      ),
                    ]),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton('Ver mi carta',
                      icon: Icons.mail, height: 56, onPressed: () => context.go('/letter')),
                ),
                TextButton(
                  onPressed: () => context.pushReplacement('/quiz/play'),
                  child: Text('Jugar otra vez',
                      style: AppText.body(14, color: AppColors.rose, w: FontWeight.w600)),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
