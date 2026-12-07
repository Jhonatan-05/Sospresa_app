import 'package:flutter/material.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Recuerdos = fotos + historia, en una sola experiencia con dos vistas.
class MemoriesScreen extends StatefulWidget {
  const MemoriesScreen({super.key});

  @override
  State<MemoriesScreen> createState() => _MemoriesScreenState();
}

class _MemoriesScreenState extends State<MemoriesScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(length: 2, vsync: this);

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StoreBuilder(
      builder: (context) => SafeArea(
        child: Column(children: [
          const AppBarX(
            title: 'Nuestros recuerdos',
            subtitle: 'Momentos que guardo conmigo',
            showBack: false,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: softShadow,
              ),
              child: TabBar(
                controller: _tabs,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  gradient: romanticGradient(),
                  borderRadius: BorderRadius.circular(999),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: AppColors.mute,
                labelStyle: AppText.body(13, w: FontWeight.w600),
                unselectedLabelStyle: AppText.body(13, w: FontWeight.w500),
                labelPadding: const EdgeInsets.symmetric(vertical: 8),
                tabs: const [
                  Tab(text: 'Fotos'),
                  Tab(text: 'Nuestra historia'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: const [
                _PhotosTab(),
                _TimelineTab(),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  static const _heights = [200.0, 150.0, 175.0, 220.0, 150.0, 165.0];

  void _openViewer(BuildContext context, int index) {
    final controller = PageController(initialPage: index);
    showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (dialogContext) => Dialog.fullscreen(
        backgroundColor: Colors.black,
        child: Stack(children: [
          PageView.builder(
            controller: controller,
            itemCount: store.photos.length,
            itemBuilder: (_, i) => Column(children: [
              Expanded(
                child: InteractiveViewer(
                  child: Image.asset(store.photos[i].file,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.favorite_rounded,
                              color: Colors.white24, size: 70))),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 10, 28, 38),
                child: Column(children: [
                  if (store.photos[i].caption.isNotEmpty)
                    Text(store.photos[i].caption,
                        textAlign: TextAlign.center,
                        style: AppText.hand(30, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('${i + 1} de ${store.photos.length}',
                      style: AppText.body(12, color: Colors.white54)),
                ]),
              ),
            ]),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: IconButton(
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(.14),
                  ),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final photos = store.photos;
    if (photos.isEmpty) {
      return const EmptyState(
        icon: Icons.photo_library_outlined,
        title: 'Pronto verás nuestros recuerdos',
        subtitle: 'Las fotos se están preparando con mucho cariño.',
      );
    }
    final left = <Widget>[], right = <Widget>[];
    for (var i = 0; i < photos.length; i++) {
      final tile = GestureDetector(
        onTap: () => _openViewer(context, i),
        child: PhotoBox(
          height: _heights[i % _heights.length],
          path: photos[i].file,
          colors: photoPalette(i),
          label: photos[i].caption,
        ),
      );
      (i.isEven ? left : right)
          .add(Padding(padding: const EdgeInsets.only(bottom: 12), child: tile));
    }
    return ListView(padding: const EdgeInsets.fromLTRB(20, 4, 20, 24), children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Column(children: left)),
        const SizedBox(width: 12),
        Expanded(child: Column(children: right)),
      ]),
    ]);
  }
}

class _TimelineTab extends StatelessWidget {
  const _TimelineTab();

  @override
  Widget build(BuildContext context) {
    final items = store.timeline;
    if (items.isEmpty) {
      return const EmptyState(
        icon: Icons.auto_stories_outlined,
        title: 'Pronto contaremos nuestra historia',
        subtitle: 'Cada momento merece su lugar.',
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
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
                  margin: const EdgeInsets.only(top: 26),
                  decoration: BoxDecoration(
                    color: AppColors.rose,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(color: AppColors.rose.withOpacity(.5), spreadRadius: 2)
                    ],
                  ),
                ),
                Expanded(
                  child: last ? const SizedBox() : Container(width: 2, color: const Color(0xFFF3B7C6)),
                ),
              ]),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: cardDeco(22),
                  child: Row(children: [
                    PhotoBox(
                      width: 84,
                      height: 84,
                      radius: BorderRadius.circular(18),
                      path: m.photo,
                      colors: photoPalette(i),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(m.date,
                            style: AppText.body(10, color: AppColors.rose, w: FontWeight.w700)
                                .copyWith(letterSpacing: .8)),
                        const SizedBox(height: 3),
                        Text(m.title, style: AppText.title(17)),
                        const SizedBox(height: 3),
                        Text(m.desc,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(11, color: AppColors.mute, height: 1.45)),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          ]),
        );
      },
    );
  }
}
