import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../core/calendar.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../core/util.dart';
import '../widgets/common.dart';

const _icons = {
  'heart': Icons.favorite,
  'movie': Icons.movie_outlined,
  'music': Icons.music_note,
  'gift': Icons.card_giftcard,
  'mail': Icons.mail_outline,
  'food': Icons.restaurant,
  'trip': Icons.flight_takeoff,
  'hug': Icons.volunteer_activism,
  'coffee': Icons.local_cafe,
  'star': Icons.star,
};

const _palette = [
  [Color(0xFFF58BA8), Color(0xFFE8577D)],
  [Color(0xFFFFD6A5), Color(0xFFF28C6F)],
  [Color(0xFFC9B6F2), Color(0xFF8E6BD1)],
  [Color(0xFFA8DADC), Color(0xFF4F9DA6)],
];

/// 1) Elige para qué día lo quiere usar. 2) Queda guardado como "programado".
Future<void> _redeem(BuildContext context, Coupon c) async {
  final now = DateTime.now();
  final d = await showDatePicker(
    context: context,
    initialDate: now.add(const Duration(days: 1)),
    firstDate: now,
    lastDate: now.add(const Duration(days: 730)),
    helpText: '¿Para cuándo lo quieres?',
    confirmText: 'Canjear',
    cancelText: 'Cancelar',
  );
  if (d == null) return;
  await store.redeem(c.id, d);
  if (context.mounted) _options(context, c, d);
}

/// Opciones del cupón ya canjeado: calendario y aviso.
void _options(BuildContext context, Coupon c, DateTime d) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.bg,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.favorite, color: AppColors.rose, size: 36),
        const SizedBox(height: 8),
        Text('¡Cupón canjeado!', style: AppText.title(24)),
        const SizedBox(height: 6),
        Text(c.title,
            textAlign: TextAlign.center,
            style: AppText.body(15, w: FontWeight.w600)),
        Text('Para el ${formatDate(d)}',
            style: AppText.body(13, color: AppColors.mute)),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton('Agregar a mi calendario',
              icon: Icons.event,
              onPressed: () => addToCalendar(
                    title: '💗 ${c.title}',
                    description:
                        '${c.desc}\n\nCupón de amor de ${store.yourName}',
                    date: d)),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton('Avisarle por mensaje',
              icon: Icons.send,
              outlined: true,
              onPressed: () => Share.share(
                  'Hola ${store.yourName} 💗 quiero canjear mi cupón "${c.title}" el ${formatDate(d)}. ¡Prepárate!')),
        ),
        TextButton(
          onPressed: () => Navigator.of(sheetContext).pop(),
          child: Text('Cerrar', style: AppText.body(14, color: AppColors.mute)),
        ),
      ]),
    ),
  );
}

class CouponsScreen extends StatelessWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StoreBuilder(
          builder: (context) => Column(children: [
            const AppBarX(title: 'Cupones de amor'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  Text('Elige el día y canjéalos cuando quieras, vida mía',
                      style: AppText.body(13, color: AppColors.mute)),
                  const SizedBox(height: 12),
                  for (var i = 0; i < store.coupons.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _Ticket(
                        store.coupons[i],
                        _palette[i % _palette.length],
                        date: DateTime.tryParse(store.redeemed[store.coupons[i].id] ?? ''),
                      ),
                    ),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Ticket extends StatelessWidget {
  const _Ticket(this.c, this.colors, {this.date});
  final Coupon c;
  final List<Color> colors;
  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final used = date != null;
    final cols = used ? const [Color(0xFFD8C9CE), Color(0xFFB9A5AC)] : colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
        decoration: cardDeco(22),
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(
              width: 84,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight, colors: cols)),
              child: Icon(_icons[c.icon] ?? Icons.favorite, color: Colors.white, size: 32),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.title,
                      style: AppText.body(15,
                          color: used ? AppColors.mute : AppColors.ink,
                          w: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(c.desc, style: AppText.body(12, color: AppColors.mute)),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: used ? () => _options(context, c, date!) : () => _redeem(context, c),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                          color: used ? AppColors.blush : AppColors.rose,
                          borderRadius: BorderRadius.circular(14)),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        if (used)
                          const Padding(
                            padding: EdgeInsets.only(right: 6),
                            child: Icon(Icons.event, size: 14, color: AppColors.deep),
                          ),
                        Flexible(
                          child: Text(
                              used ? 'Para el ${formatShort(date!)}' : 'Canjear',
                              overflow: TextOverflow.ellipsis,
                              style: AppText.body(12,
                                  color: used ? AppColors.deep : Colors.white,
                                  w: FontWeight.w600)),
                        ),
                      ]),
                    ),
                  ),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
