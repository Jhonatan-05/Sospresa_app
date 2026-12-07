import 'package:flutter/material.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = store.timeline;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          const AppBarX(title: 'Nuestra historia', subtitle: 'Los momentos que nos trajeron aquí'),
          Expanded(
            child: items.isEmpty
                ? const EmptyState(
                    icon: Icons.auto_stories_outlined,
                    title: 'Pronto contaremos nuestra historia',
                    subtitle: 'Cada momento merece su lugar.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final m = items[i];
                      final last = i == items.length - 1;
                      final extra = m.photo == null ? 0.0 : 112.0;
                      return IntrinsicHeight(
                        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          SizedBox(
                            width: 18,
                            child: Column(children: [
                              Container(
                                width: 18,
                                height: 18,
                                margin: const EdgeInsets.only(top: 28),
                                decoration: BoxDecoration(
                                  color: AppColors.rose,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 3),
                                  boxShadow: [
                                    BoxShadow(
                                        color: AppColors.rose.withOpacity(.5),
                                        spreadRadius: 2)
                                  ],
                                ),
                              ),
                              Expanded(
                                child: last
                                    ? const SizedBox()
                                    : Container(width: 2, color: const Color(0xFFF3B7C6)),
                              ),
                            ]),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: Container(
                                decoration: cardDeco(24),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: Column(children: [
                                    if (m.photo != null)
                                      PhotoBox(
                                        height: extra,
                                        path: m.photo,
                                        radius: BorderRadius.zero,
                                        colors: photoPalette(i),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: AppColors.blush,
                                                borderRadius: BorderRadius.circular(999),
                                              ),
                                              child: Text(m.date,
                                                  style: AppText.body(9,
                                                          color: AppColors.rose,
                                                          w: FontWeight.w700)
                                                      .copyWith(letterSpacing: .7)),
                                            ),
                                          ]),
                                          const SizedBox(height: 6),
                                          Text(m.title, style: AppText.title(19)),
                                          const SizedBox(height: 3),
                                          Text(m.desc,
                                              style: AppText.body(12,
                                                  color: AppColors.mute, height: 1.45)),
                                        ],
                                      ),
                                    ),
                                  ]),
                                ),
                              ),
                            ),
                          ),
                        ]),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
