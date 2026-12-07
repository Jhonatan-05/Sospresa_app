import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const arch = BorderRadius.only(
      topLeft: Radius.circular(115),
      topRight: Radius.circular(115),
      bottomLeft: Radius.circular(28),
      bottomRight: Radius.circular(28),
    );
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF58BA8), Color(0xFF7A2342)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 230,
                  height: 290,
                  foregroundDecoration: BoxDecoration(
                      borderRadius: arch,
                      border: Border.all(color: Colors.white, width: 6)),
                  child: PhotoBox(
                    radius: arch,
                    path: store.photos.isEmpty ? null : store.photos.first.file,
                  ),
                ),
                const SizedBox(height: 22),
                Text('UNA SORPRESA PARA TI',
                    style: AppText.body(12,
                            color: Colors.white70, w: FontWeight.w500)
                        .copyWith(letterSpacing: 2.4)),
                const SizedBox(height: 14),
                Text('Felicidades,\nmi reina',
                    textAlign: TextAlign.center,
                    style: AppText.title(42, color: Colors.white, w: FontWeight.w700)
                        .copyWith(height: 1.2)),
                const SizedBox(height: 14),
                Text(
                  'Hice esto con todo mi corazón\npara recordarte cuánto te amo.',
                  textAlign: TextAlign.center,
                  style: AppText.body(15, color: Colors.white.withOpacity(.9))
                      .copyWith(height: 1.6),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: FilledButton(
                    onPressed: () => context.go('/home'),
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: const StadiumBorder()),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Abrir mi sorpresa',
                            style: AppText.body(16,
                                color: AppColors.deep, w: FontWeight.w600)),
                        const SizedBox(width: 10),
                        const Icon(Icons.arrow_forward,
                            size: 20, color: AppColors.deep),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
