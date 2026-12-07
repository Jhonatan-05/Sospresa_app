import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../core/util.dart';
import '../widgets/common.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        if (store.photos.isNotEmpty)
          Image.asset(store.photos.first.file, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const ColoredBox(color: AppColors.deep))
        else
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFF28AA6), Color(0xFF7A2442)],
              ),
            ),
          ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 0.42, 0.70, 1.0],
              colors: [Color(0x22000000), Color(0xAA3A0E20), Color(0xF23A0E20), Color(0xFF2A0916)],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.14),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.white.withOpacity(.22)),
                  ),
                  child: Text(
                    'UNA SORPRESA PARA TI',
                    style: AppText.body(10, color: Colors.white, w: FontWeight.w600)
                        .copyWith(letterSpacing: 2.2),
                  ),
                ),
              ]),
              const Spacer(),
              Reveal(
                child: Column(children: [
                  const HeartBadge(size: 64),
                  const SizedBox(height: 22),
                  Text(
                    'Feliz cumpleaños,\n${store.herName.toLowerCase()}',
                    textAlign: TextAlign.center,
                    style: AppText.title(44, color: Colors.white, w: FontWeight.w700, height: 1.1),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${store.daysTogether} ${daysLabel(store.daysTogether)} a tu lado',
                    style: AppText.body(13, color: AppColors.blush2, w: FontWeight.w500)
                        .copyWith(letterSpacing: .4),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Hice esto con todo mi corazón\npara recordarte cuánto te amo.',
                    textAlign: TextAlign.center,
                    style: AppText.body(14, color: Colors.white.withOpacity(.86), height: 1.6),
                  ),
                ]),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: FilledButton(
                  onPressed: () => context.go('/home'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.deep,
                    shape: const StadiumBorder(),
                    elevation: 0,
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('Abrir mi sorpresa',
                        style: AppText.body(16, color: AppColors.deep, w: FontWeight.w700)),
                    const SizedBox(width: 10),
                    const Icon(Icons.arrow_forward_rounded, size: 20, color: AppColors.deep),
                  ]),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => context.go('/surprises'),
                child: Text('Ver todas las sorpresas',
                    style: AppText.body(13, color: Colors.white.withOpacity(.82), w: FontWeight.w500)),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
