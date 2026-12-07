import 'package:flutter/material.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Galería de solo lectura: las fotos las pone el creador en assets/photos.
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  static const _heights = [190.0, 150.0, 170.0, 210.0, 150.0, 160.0];
  static const _palette = [
    [Color(0xFFFFC2D1), Color(0xFFE8577D)],
    [Color(0xFFFFD6A5), Color(0xFFF28C6F)],
    [Color(0xFFC9B6F2), Color(0xFF8E6BD1)],
    [Color(0xFFA8DADC), Color(0xFF4F9DA6)],
    [Color(0xFFFFC8DD), Color(0xFFCDB4DB)],
    [Color(0xFFFFE5B4), Color(0xFFE9A15B)],
  ];

  void _view(BuildContext context, int index) {
    final controller = PageController(initialPage: index);
    showDialog<void>(
      context: context,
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
                          child: Icon(Icons.image_outlined,
                              color: Colors.white54, size: 64))),
                ),
              ),
              if (store.photos[i].caption.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
                  child: Text(store.photos[i].caption,
                      style: AppText.hand(26, color: Colors.white)),
                ),
            ]),
          ),
          Positioned(
              top: 40,
              right: 16,
              child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.of(dialogContext).pop())),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final photos = store.photos;
    final left = <Widget>[], right = <Widget>[];
    for (var i = 0; i < photos.length; i++) {
      final tile = GestureDetector(
        onTap: () => _view(context, i),
        child: PhotoBox(
          height: _heights[i % _heights.length],
          path: photos[i].file,
          colors: _palette[i % _palette.length],
          label: photos[i].caption,
        ),
      );
      (i.isEven ? left : right)
          .add(Padding(padding: const EdgeInsets.only(bottom: 12), child: tile));
    }
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const AppBarX(title: 'Nuestros momentos', showBack: false),
          if (photos.isEmpty)
            Padding(
              padding: const EdgeInsets.all(40),
              child: Text('Pronto verás aquí nuestros recuerdos 💗',
                  textAlign: TextAlign.center,
                  style: AppText.body(14, color: AppColors.mute)),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Column(children: left)),
                const SizedBox(width: 12),
                Expanded(child: Column(children: right)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
