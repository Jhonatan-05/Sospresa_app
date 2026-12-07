import 'package:flutter/material.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

class TimelineScreen extends StatelessWidget {
  const TimelineScreen({super.key});

  static const _palette = [
    [Color(0xFFFFC2D1), Color(0xFFE8577D)],
    [Color(0xFFFFD6A5), Color(0xFFF28C6F)],
    [Color(0xFFA8DADC), Color(0xFF4F9DA6)],
    [Color(0xFFC9B6F2), Color(0xFF8E6BD1)],
  ];

  @override
  Widget build(BuildContext context) {
    final items = store.timeline;
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          const AppBarX(title: 'Nuestra historia'),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: Text('Pronto contaremos nuestra historia 💗',
                        style: AppText.body(14, color: AppColors.mute)))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final m = items[i];
                      final last = i == items.length - 1;
                      return IntrinsicHeight(
                        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          SizedBox(
                            width: 18,
                            child: Column(children: [
                              Container(
                                width: 16,
                                height: 16,
                                margin: const EdgeInsets.only(top: 22),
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
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: cardDeco(20),
                                child: Row(children: [
                                  Expanded(
                                    child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(m.date,
                                              style: AppText.body(11,
                                                      color: AppColors.rose,
                                                      w: FontWeight.w600)
                                                  .copyWith(letterSpacing: 0.6)),
                                          const SizedBox(height: 2),
                                          Text(m.title, style: AppText.title(17)),
                                          const SizedBox(height: 2),
                                          Text(m.desc,
                                              style: AppText.body(12, color: AppColors.mute)),
                                        ]),
                                  ),
                                  const SizedBox(width: 12),
                                  PhotoBox(
                                      width: 72,
                                      height: 72,
                                      radius: BorderRadius.circular(16),
                                      path: m.photo,
                                      colors: _palette[i % _palette.length]),
                                ]),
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
