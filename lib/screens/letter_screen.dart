import 'package:flutter/material.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Carta de solo lectura (el texto está en assets/content.json).
class LetterScreen extends StatelessWidget {
  const LetterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const AppBarX(
              title: 'Mi carta para ti',
              showBack: false,
              action: Icon(Icons.favorite_border, color: AppColors.rose)),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
              decoration: BoxDecoration(
                color: AppColors.paper,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFF3E3D0)),
                boxShadow: softShadow,
              ),
              child: Stack(children: [
                Positioned(
                  right: 0,
                  top: 0,
                  child: Transform.rotate(
                      angle: -0.26,
                      child: const Icon(Icons.favorite, color: AppColors.rose, size: 30)),
                ),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${store.letterTo},',
                      style: AppText.hand(36, color: AppColors.deep, w: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(store.letterBody,
                      style: letterStyle(
                          store.letterFont, 22, letterColors[store.letterColor.clamp(0, 2)])),
                  const SizedBox(height: 14),
                  Text('Con todo mi amor,', style: AppText.hand(22)),
                  Text(store.yourName, style: AppText.signature(40)),
                ]),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
