import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme.dart';
import '../widgets/common.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key, required this.score, required this.total});
  final int score, total;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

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
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = widget.total == 0 ? 0.0 : widget.score / widget.total;
    final title = ratio == 1
        ? '¡Lo sabes todo\nde nosotros!'
        : ratio >= .5
            ? '¡Casi perfecto,\nmi amor!'
            : '¡Hay que seguir\nconociéndonos!';
    final subtitle = ratio == 1
        ? 'Me encanta que me conozcas así.'
        : ratio >= .5
            ? 'Te falta poquito para el pleno.'
            : 'Tendré que contarte más secretos.';
    final stars = (ratio * 5).round();
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.bg, AppColors.blush],
          ),
        ),
        child: Stack(children: [
          for (final c in _confetti)
            Align(
              alignment: Alignment(c[0] as double, c[1] as double),
              child: FadeTransition(
                opacity: CurvedAnimation(parent: _c, curve: Curves.easeOut),
                child: Container(
                  width: c[2] as double,
                  height: c[2] as double,
                  decoration: BoxDecoration(color: c[3] as Color, shape: BoxShape.circle),
                ),
              ),
            ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(children: [
                const SizedBox(height: 12),
                ScaleTransition(
                  scale: CurvedAnimation(parent: _c, curve: Curves.elasticOut),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: heroShadow,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFF58BA8), Color(0xFF9E3252)],
                      ),
                    ),
                    child: const Icon(Icons.favorite_rounded, size: 74, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 22),
                Text(title,
                    textAlign: TextAlign.center,
                    style: AppText.title(36, color: AppColors.deep, w: FontWeight.w700)
                        .copyWith(height: 1.18)),
                const SizedBox(height: 8),
                Text(subtitle,
                    textAlign: TextAlign.center,
                    style: AppText.body(14, color: AppColors.mute)),
                const SizedBox(height: 10),
                Text('Respondiste ${widget.score} de ${widget.total} correctas',
                    textAlign: TextAlign.center,
                    style: AppText.body(13, color: AppColors.deep, w: FontWeight.w600)),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (var i = 0; i < 5; i++)
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 250 + i * 90),
                      curve: Curves.easeOutBack,
                      builder: (_, v, __) => Transform.scale(
                        scale: v,
                        child: Icon(i < stars ? Icons.star_rounded : Icons.star_border_rounded,
                            size: 34, color: AppColors.gold),
                      ),
                    ),
                ]),
                const SizedBox(height: 24),
                InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => context.go('/letter'),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: cardDeco(24),
                    child: Row(children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: romanticGradient(),
                        ),
                        child: const Icon(Icons.card_giftcard_rounded,
                            color: Colors.white, size: 28),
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
                      const Icon(Icons.chevron_right_rounded, color: AppColors.mute),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: PrimaryButton('Ver mi carta',
                      icon: Icons.mail_rounded, height: 56,
                      onPressed: () => context.go('/letter')),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => context.pushReplacement('/quiz/play'),
                  child: Text('Jugar otra vez',
                      style: AppText.body(14, color: AppColors.rose, w: FontWeight.w600)),
                ),
                const SizedBox(height: 14),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}
