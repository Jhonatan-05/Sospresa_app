import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';

BoxDecoration cardDeco([double r = 22]) => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(r),
    boxShadow: softShadow);

/// Reconstruye cuando cambia el estado global.
class StoreBuilder extends StatelessWidget {
  const StoreBuilder({super.key, required this.builder});
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: store, builder: (c, _) => builder(c));
}

/// Foto del asset (si existe) o marcador de posición con degradado.
class PhotoBox extends StatelessWidget {
  const PhotoBox({
    super.key,
    this.width,
    this.height,
    this.colors = const [Color(0xFFFFC2D1), AppColors.rose],
    this.radius,
    this.path,
    this.label,
  });

  final double? width, height;
  final List<Color> colors;
  final BorderRadius? radius;
  final String? path;
  final String? label;

  Widget _placeholder() => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
        ),
        child: LayoutBuilder(builder: (context, bc) {
          final side = bc.biggest.shortestSide;
          final size = (side.isFinite ? side : 100) * 0.3;
          return Center(
              child: Icon(Icons.image_outlined, color: Colors.white70, size: size));
        }),
      );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius ?? BorderRadius.circular(22),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(fit: StackFit.expand, children: [
          if (path != null)
            Image.asset(path!,
                fit: BoxFit.cover, errorBuilder: (_, __, ___) => _placeholder())
          else
            _placeholder(),
          if (label != null && label!.isNotEmpty)
            Positioned(
              left: 10,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.92),
                    borderRadius: BorderRadius.circular(12)),
                child: Text(label!, style: AppText.body(11, w: FontWeight.w500)),
              ),
            ),
        ]),
      ),
    );
  }
}

class RoundBtn extends StatelessWidget {
  const RoundBtn(
      {super.key, required this.icon, required this.onTap, this.color});
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
            color: Colors.white, shape: BoxShape.circle, boxShadow: softShadow),
        child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: onTap,
            icon: Icon(icon, size: 20, color: color ?? AppColors.ink)),
      );
}

class AppBarX extends StatelessWidget {
  const AppBarX(
      {super.key, required this.title, this.action, this.showBack = true});
  final String title;
  final Widget? action;
  final bool showBack;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
        child: Row(children: [
          SizedBox(
            width: 40,
            child: showBack
                ? RoundBtn(
                    icon: Icons.chevron_left,
                    onTap: () => context.canPop()
                        ? context.pop()
                        : context.go('/home'))
                : null,
          ),
          Expanded(
              child: Center(child: Text(title, style: AppText.title(20)))),
          SizedBox(width: 40, child: action),
        ]),
      );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(this.label,
      {super.key,
      this.onPressed,
      this.icon,
      this.outlined = false,
      this.height = 54,
      this.iconAfter = false});

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined, iconAfter;
  final double height;

  @override
  Widget build(BuildContext context) {
    final fg = outlined ? AppColors.rose : Colors.white;
    final child = Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null && !iconAfter) ...[
        Icon(icon, size: 18, color: fg),
        const SizedBox(width: 8)
      ],
      Flexible(
          child: Text(label,
              overflow: TextOverflow.ellipsis,
              style: AppText.body(15, color: fg, w: FontWeight.w600))),
      if (icon != null && iconAfter) ...[
        const SizedBox(width: 8),
        Icon(icon, size: 18, color: fg)
      ],
    ]);
    return SizedBox(
      height: height,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.rose, width: 1.5),
                  shape: const StadiumBorder()),
              child: child)
          : FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                  backgroundColor: AppColors.rose,
                  disabledBackgroundColor: AppColors.line,
                  shape: const StadiumBorder()),
              child: child),
    );
  }
}
