import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../core/calendar.dart';
import '../core/store.dart';
import '../core/theme.dart';
import '../core/util.dart';
import '../widgets/common.dart';

const _icons = {
  'heart': Icons.favorite_rounded,
  'movie': Icons.movie_outlined,
  'music': Icons.music_note_rounded,
  'gift': Icons.card_giftcard_rounded,
  'mail': Icons.mail_outline_rounded,
  'food': Icons.restaurant_rounded,
  'trip': Icons.flight_takeoff_rounded,
  'hug': Icons.volunteer_activism_rounded,
  'coffee': Icons.local_cafe_rounded,
  'star': Icons.star_rounded,
};

const _palette = [
  [Color(0xFFF58BA8), Color(0xFFE85D7A)],
  [Color(0xFFFFD6A5), Color(0xFFE59A6A)],
  [Color(0xFFC9B6F2), Color(0xFF8D7AE6)],
  [Color(0xFFA8DADC), Color(0xFF4F9DA6)],
  [Color(0xFFF7C6DA), Color(0xFFD07AA8)],
  [Color(0xFFFFE5B4), Color(0xFFD3A24C)],
];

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

void _options(BuildContext context, Coupon c, DateTime d) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.bg,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
    builder: (sheetContext) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 30),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          width: 44,
          height: 5,
          decoration: BoxDecoration(
            color: AppColors.line,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        const SizedBox(height: 18),
        const HeartBadge(size: 62),
        const SizedBox(height: 12),
        Text('¡Cupón canjeado!', style: AppText.title(25)),
        const SizedBox(height: 5),
        Text(c.title,
            textAlign: TextAlign.center,
            style: AppText.body(15, w: FontWeight.w600)),
        Text('Para el ${formatDate(d)}',
            style: AppText.body(13, color: AppColors.mute)),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton('Agregar a mi calendario',
              icon: Icons.event_rounded,
              onPressed: () => addToCalendar(
                    title: '❤️ ${c.title}',
                    description:
                        '${c.desc}\n\nCupón de amor de ${store.yourName}',
                    date: d,
                  )),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: PrimaryButton('Avisarle por mensaje',
              icon: Icons.send_rounded,
              outlined: true,
              onPressed: () => Share.share(
                  'Hola ${store.yourName} ❤️ quiero canjear mi cupón "${c.title}" el ${formatDate(d)}. ¡Prepárate!')),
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
          builder: (context) {
            final available = store.coupons
                .where((c) => !store.redeemed.containsKey(c.id))
                .toList();
            final scheduled = store.coupons
                .where((c) => store.redeemed.containsKey(c.id))
                .toList();
            return Column(children: [
              const AppBarX(
                title: 'Cupones de amor',
                subtitle: 'Elige el día y canjéalos cuando quieras',
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  children: [
                    if (store.coupons.isEmpty)
                      const EmptyState(
                        icon: Icons.card_giftcard_rounded,
                        title: 'Pronto habrá cupones',
                        subtitle: 'Estoy preparando sorpresas para ti.',
                      ),
                    if (available.isNotEmpty) ...[
                      _SectionLabel('Disponibles', '${available.length}'),
                      const SizedBox(height: 10),
                      for (var i = 0; i < available.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _Ticket(
                            available[i],
                            _palette[store.coupons.indexOf(available[i]) % _palette.length],
                          ),
                        ),
                      const SizedBox(height: 8),
                    ],
                    if (scheduled.isNotEmpty) ...[
                      _SectionLabel('Programados', '${scheduled.length}'),
                      const SizedBox(height: 10),
                      for (var i = 0; i < scheduled.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _Ticket(
                            scheduled[i],
                            _palette[store.coupons.indexOf(scheduled[i]) % _palette.length],
                            date: DateTime.tryParse(
                                store.redeemed[scheduled[i].id] ?? ''),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ]);
          },
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.title, this.count);
  final String title, count;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(title, style: AppText.title(19)),
      const SizedBox(width: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.blush,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(count, style: AppText.body(11, color: AppColors.rose, w: FontWeight.w700)),
      ),
    ]);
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
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: softShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(
              width: 82,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: cols),
              ),
              child: Stack(alignment: Alignment.center, children: [
                Positioned(
                  right: -12,
                  bottom: -12,
                  child: Icon(_icons[c.icon] ?? Icons.favorite_rounded,
                      color: Colors.white.withOpacity(.16), size: 58),
                ),
                Icon(_icons[c.icon] ?? Icons.favorite_rounded,
                    color: Colors.white, size: 30),
              ]),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(
                      child: Text(c.title,
                          style: AppText.body(15,
                              color: used ? AppColors.mute : AppColors.ink,
                              w: FontWeight.w700)),
                    ),
                    if (used)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.blush,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text('Canjeado',
                            style: AppText.body(9, color: AppColors.deep, w: FontWeight.w700)),
                      ),
                  ]),
                  const SizedBox(height: 3),
                  Text(c.desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body(11, color: AppColors.mute, height: 1.4)),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: used
                        ? () => _options(context, c, date!)
                        : () => _redeem(context, c),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: used ? AppColors.blush : AppColors.rose,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        if (used)
                          const Padding(
                            padding: EdgeInsets.only(right: 5),
                            child: Icon(Icons.event_rounded, size: 13, color: AppColors.deep),
                          ),
                        Text(
                          used ? 'Para el ${formatShort(date!)}' : 'Canjear ahora',
                          style: AppText.body(11,
                              color: used ? AppColors.deep : Colors.white,
                              w: FontWeight.w600),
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
