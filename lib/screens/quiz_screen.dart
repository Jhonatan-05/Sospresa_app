import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Pestaña "Preguntas": portada del juego.
class QuizIntroScreen extends StatelessWidget {
  const QuizIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) {
        final n = store.questions.length;
        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 24),
            children: [
              const AppBarX(title: '¿Cuánto me conoces?', showBack: false),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: cardDeco(28),
                  child: Column(children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                          color: AppColors.blush, shape: BoxShape.circle),
                      child: const Icon(Icons.help_outline, size: 36, color: AppColors.rose),
                    ),
                    const SizedBox(height: 16),
                    Text('Pon a prueba\ntu memoria',
                        textAlign: TextAlign.center,
                        style: AppText.title(28, w: FontWeight.w700)),
                    const SizedBox(height: 10),
                    Text(
                      n == 0
                          ? 'Muy pronto habrá preguntas para ti.'
                          : '$n preguntas preparadas con cariño.\nSi aciertas, hay premio.',
                      textAlign: TextAlign.center,
                      style: AppText.body(14, color: AppColors.mute).copyWith(height: 1.6),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: n == 0
                          ? const SizedBox.shrink()
                          : PrimaryButton('Comenzar',
                              icon: Icons.arrow_forward,
                              iconAfter: true,
                              onPressed: () => context.push('/quiz/play')),
                    ),
                  ]),
                ),
              ),
            ],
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

  void _next() {
    final qs = store.questions;
    if (_sel == qs[_i].correct) _score++;
    if (_i + 1 < qs.length) {
      setState(() {
        _i++;
        _sel = null;
      });
    } else {
      context.pushReplacement('/result?score=$_score&total=${qs.length}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final qs = store.questions;
    if (qs.isEmpty) {
      return const Scaffold(body: SafeArea(child: Column(children: [AppBarX(title: '¿Cuánto me conoces?')])));
    }
    final q = qs[_i];
    final progress = (_i + 1) / qs.length;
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
                      style: AppText.body(13, color: AppColors.rose, w: FontWeight.w600)),
                ]),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    color: AppColors.rose,
                    backgroundColor: AppColors.blush,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: cardDeco(28),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                          color: AppColors.blush, shape: BoxShape.circle),
                      child: const Icon(Icons.help_outline, color: AppColors.rose),
                    ),
                    const SizedBox(height: 14),
                    Text(q.text, style: AppText.title(24).copyWith(height: 1.3)),
                    const SizedBox(height: 14),
                    Text('Elige una respuesta',
                        style: AppText.body(13, color: AppColors.mute)),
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
                      onTap: () => setState(() => _sel = k),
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
                _i + 1 < qs.length ? 'Siguiente' : 'Ver resultado',
                icon: Icons.arrow_forward,
                iconAfter: true,
                height: 56,
                onPressed: _sel == null ? null : _next,
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option(
      {required this.letter,
      required this.text,
      required this.selected,
      required this.onTap});
  final String letter, text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? AppColors.blush : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
                color: selected ? AppColors.rose : AppColors.line,
                width: selected ? 2 : 1),
          ),
          child: Row(children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: selected ? AppColors.rose : AppColors.blush,
              child: Text(letter,
                  style: AppText.body(14,
                      color: selected ? Colors.white : AppColors.rose,
                      w: FontWeight.w600)),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Text(text,
                    style: AppText.body(15,
                        color: selected ? AppColors.deep : AppColors.ink,
                        w: FontWeight.w500))),
            if (selected) const Icon(Icons.check, size: 20, color: AppColors.rose),
          ]),
        ),
      );
}
