import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Pestaña del quiz: portada del juego.
class QuizIntroScreen extends StatelessWidget {
  const QuizIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) {
        final n = store.questions.length;
        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                const AppBarX(title: '¿Cuánto me conoces?'),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: cardDeco(28),
                    child: Column(children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: const BoxDecoration(
                            color: AppColors.blush, shape: BoxShape.circle),
                        child: const Icon(Icons.psychology_alt_rounded,
                            size: 38, color: AppColors.rose),
                      ),
                      const SizedBox(height: 16),
                      Text('Pon a prueba\ntu memoria',
                          textAlign: TextAlign.center,
                          style: AppText.title(30, w: FontWeight.w700)),
                      const SizedBox(height: 10),
                      Text(
                        n == 0
                            ? 'Muy pronto habrá preguntas para ti.'
                            : '$n preguntas preparadas con cariño.\nSi aciertas, hay premio.',
                        textAlign: TextAlign.center,
                        style: AppText.body(14, color: AppColors.mute).copyWith(height: 1.65),
                      ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: n == 0
                            ? const SizedBox.shrink()
                            : PrimaryButton('Comenzar',
                                icon: Icons.arrow_forward_rounded,
                                iconAfter: true,
                                onPressed: () => context.push('/quiz/play')),
                      ),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class QuizPlayScreen extends StatefulWidget {
  const QuizPlayScreen({super.key});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  int _i = 0;
  int? _sel;
  int _score = 0;
  bool _answered = false;

  void _select(int k) {
    if (_answered) return;
    setState(() {
      _sel = k;
      _answered = true;
      if (k == store.questions[_i].correct) _score++;
    });
  }

  void _next() {
    final qs = store.questions;
    if (_i + 1 < qs.length) {
      setState(() {
        _i++;
        _sel = null;
        _answered = false;
      });
    } else {
      store.saveBestQuiz(_score, qs.length);
      context.pushReplacement('/result?score=$_score&total=${qs.length}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final qs = store.questions;
    if (qs.isEmpty) {
      return const Scaffold(
        body: SafeArea(
          child: Column(children: [AppBarX(title: '¿Cuánto me conoces?')]),
        ),
      );
    }
    final q = qs[_i];
    final progress = (_i + 1) / qs.length;
    final correct = _sel == q.correct;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          const AppBarX(title: '¿Cuánto me conoces?'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Pregunta ${_i + 1} de ${qs.length}',
                      style: AppText.body(13, color: AppColors.mute, w: FontWeight.w500)),
                  Text('${(progress * 100).round()}%',
                      style: AppText.body(13, color: AppColors.rose, w: FontWeight.w700)),
                ]),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progress),
                    duration: const Duration(milliseconds: 450),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, __) => LinearProgressIndicator(
                      value: v,
                      minHeight: 9,
                      color: AppColors.rose,
                      backgroundColor: AppColors.blush,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: cardDeco(28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: const BoxDecoration(
                          color: AppColors.blush, shape: BoxShape.circle),
                      child: const Icon(Icons.psychology_alt_rounded, color: AppColors.rose),
                    ),
                    const SizedBox(height: 14),
                    Text(q.text, style: AppText.title(25, height: 1.25)),
                    const SizedBox(height: 12),
                    Text(
                      _answered
                          ? (correct ? '¡Exacto, mi amor! Sabía que sí.' : 'Casi… la respuesta correcta está marcada.')
                          : 'Elige una respuesta',
                      style: AppText.body(13,
                          color: _answered
                              ? (correct ? const Color(0xFF2C8C6B) : AppColors.rose)
                              : AppColors.mute,
                          w: _answered ? FontWeight.w600 : FontWeight.w400),
                    ),
                  ]),
                ),
                const SizedBox(height: 16),
                for (var k = 0; k < q.options.length; k++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _Option(
                      letter: 'ABCD'[k],
                      text: q.options[k],
                      selected: _sel == k,
                      correct: _answered && k == q.correct,
                      wrong: _answered && _sel == k && k != q.correct,
                      onTap: () => _select(k),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                _i + 1 < qs.length ? 'Siguiente pregunta' : 'Ver resultado',
                icon: Icons.arrow_forward_rounded,
                iconAfter: true,
                height: 56,
                onPressed: _answered ? _next : null,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.letter,
    required this.text,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final String letter, text;
  final bool selected, correct, wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color border;
    final Color fg;
    final Color bubble;
    final Color bubbleText;
    if (correct) {
      bg = const Color(0xFFE8F7F0);
      border = const Color(0xFF4FAF8C);
      fg = const Color(0xFF1E6B52);
      bubble = const Color(0xFF4FAF8C);
      bubbleText = Colors.white;
    } else if (wrong) {
      bg = const Color(0xFFFFECF0);
      border = AppColors.rose;
      fg = AppColors.deep;
      bubble = AppColors.rose;
      bubbleText = Colors.white;
    } else if (selected) {
      bg = AppColors.blush;
      border = AppColors.rose;
      fg = AppColors.deep;
      bubble = AppColors.rose;
      bubbleText = Colors.white;
    } else {
      bg = Colors.white;
      border = AppColors.line;
      fg = AppColors.ink;
      bubble = AppColors.blush;
      bubbleText = AppColors.rose;
    }
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: const BoxConstraints(minHeight: 62),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border, width: selected || correct ? 2 : 1),
        ),
        child: Row(children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: bubble,
            child: Text(letter,
                style: AppText.body(14, color: bubbleText, w: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text,
                style: AppText.body(15, color: fg, w: FontWeight.w500)),
          ),
          if (correct) const Icon(Icons.check_circle_rounded, color: Color(0xFF4FAF8C), size: 22),
          if (wrong) const Icon(Icons.cancel_rounded, color: AppColors.rose, size: 22),
        ]),
      ),
    );
  }
}
