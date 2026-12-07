import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme.dart';
import '../widgets/common.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const AppBarX(title: 'Más sorpresas', showBack: false),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Container(
              decoration: cardDeco(20),
              child: Column(children: [
                _Tile(Icons.music_note, 'Nuestra música', () => context.push('/music')),
                _Tile(Icons.schedule, 'Nuestra historia', () => context.push('/timeline')),
                _Tile(Icons.card_giftcard, 'Cupones de amor', () => context.push('/coupons')),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.icon, this.title, this.onTap);
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
        onTap: onTap,
        leading: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(color: AppColors.blush, shape: BoxShape.circle),
          child: Icon(icon, size: 20, color: AppColors.rose),
        ),
        title: Text(title, style: AppText.body(14, w: FontWeight.w500)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.mute),
      );
}
