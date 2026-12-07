import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';

BoxDecoration cardDeco([double r = 24]) => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: AppColors.line.withOpacity(.55)),
      boxShadow: softShadow,
    );

class StoreBuilder extends StatelessWidget {
  const StoreBuilder({super.key, required this.builder});
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: store, builder: (c, _) => builder(c));
}

class PhotoBox extends StatelessWidget {
  const PhotoBox({
    super.key,
    this.width,
    this.height,
    this.colors = const [Color(0xFFFFC2D1), AppColors.rose],
    this.radius,
    this.path,
    this.label,
    this.fit = BoxFit.cover,
    this.child,
  });

  final double? width, height;
  final List<Color> colors;
  final BorderRadius? radius;
  final String? path;
  final String? label;
  final BoxFit fit;
  final Widget? child;

  Widget _placeholder() => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: colors,
          ),
        ),
        child: LayoutBuilder(builder: (context, bc) {
          final side = bc.biggest.shortestSide;
          final size = (side.isFinite ? side : 100) * 0.28;
          return Center(
            child: Icon(Icons.favorite_rounded, color: Colors.white70, size: size),
          );
        }),
      );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: radius ?? BorderRadius.circular(24),
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(fit: StackFit.expand, children: [
          if (path != null)
            Image.asset(path!, fit: fit, errorBuilder: (_, __, ___) => _placeholder())
          else
            _placeholder(),
          if (child != null) child!,
          if (label != null && label!.isNotEmpty)
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.92),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    label!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(11, w: FontWeight.w600),
                  ),
                ),
              ),
            ),
        ]),
      ),
    );
  }
}

class RoundBtn extends StatelessWidget {
  const RoundBtn({super.key, required this.icon, required this.onTap, this.color, this.bg});
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;
  final Color? bg;

  @override
  Widget build(BuildContext context) => Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: bg ?? Colors.white,
          shape: BoxShape.circle,
          boxShadow: softShadow,
        ),
        child: IconButton(
          padding: EdgeInsets.zero,
          onPressed: onTap,
          icon: Icon(icon, size: 20, color: color ?? AppColors.ink),
        ),
      );
}

class AppBarX extends StatelessWidget {
  const AppBarX({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
    this.showBack = true,
    this.backTo,
  });
  final String title;
  final String? subtitle;
  final Widget? action;
  final bool showBack;
  final String? backTo;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
        child: Row(children: [
          SizedBox(
            width: 42,
            child: showBack
                ? RoundBtn(
                    icon: Icons.chevron_left_rounded,
                    onTap: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(backTo ?? '/home');
                      }
                    },
                  )
                : null,
          ),
          Expanded(
            child: Column(children: [
              Text(title, textAlign: TextAlign.center, style: AppText.title(22)),
              if (subtitle != null)
                Text(subtitle!,
                    textAlign: TextAlign.center,
                    style: AppText.body(12, color: AppColors.mute)),
            ]),
          ),
          SizedBox(width: 42, child: action),
        ]),
      );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
    this.label, {
    super.key,
    this.onPressed,
    this.icon,
    this.outlined = false,
    this.height = 54,
    this.iconAfter = false,
    this.color,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined, iconAfter;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final fg = outlined ? (color ?? AppColors.rose) : Colors.white;
    final child = Row(mainAxisSize: MainAxisSize.min, children: [
      if (icon != null && !iconAfter) ...[
        Icon(icon, size: 18, color: fg),
        const SizedBox(width: 8),
      ],
      Flexible(
        child: Text(
          label,
          overflow: TextOverflow.ellipsis,
          style: AppText.body(15, color: fg, w: FontWeight.w600),
        ),
      ),
      if (icon != null && iconAfter) ...[
        const SizedBox(width: 8),
        Icon(icon, size: 18, color: fg),
      ],
    ]);
    return SizedBox(
      height: height,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: color ?? AppColors.rose, width: 1.4),
                shape: const StadiumBorder(),
              ),
              child: child,
            )
          : FilledButton(
              onPressed: onPressed,
              style: FilledButton.styleFrom(
                backgroundColor: color ?? AppColors.rose,
                disabledBackgroundColor: AppColors.line,
                shape: const StadiumBorder(),
              ),
              child: child,
            ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.subtitle, this.action});
  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppText.title(22)),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(subtitle!, style: AppText.body(12, color: AppColors.mute)),
            ],
          ]),
        ),
        if (action != null) action!,
      ]),
    );
  }
}

class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = 0});
  final Widget child;
  final int delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 550),
  );
  late final Animation<double> _opacity =
      CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  late final Animation<Offset> _slide = Tween(
    begin: const Offset(0, 0.06),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _c, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class SoftPill extends StatelessWidget {
  const SoftPill({super.key, required this.icon, required this.label, this.color});
  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.rose;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: c.withOpacity(.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: c.withOpacity(.12)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 15, color: c),
        const SizedBox(width: 6),
        Text(label, style: AppText.body(12, color: c, w: FontWeight.w600)),
      ]),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: cardDeco(28),
        child: Column(children: [
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(color: AppColors.blush, shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.rose, size: 32),
          ),
          const SizedBox(height: 14),
          Text(title, textAlign: TextAlign.center, style: AppText.title(22)),
          const SizedBox(height: 6),
          Text(subtitle,
              textAlign: TextAlign.center,
              style: AppText.body(13, color: AppColors.mute, height: 1.6)),
        ]),
      ),
    );
  }
}

class HeartBadge extends StatelessWidget {
  const HeartBadge({super.key, this.size = 54});
  final double size;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: romanticGradient(),
        shape: BoxShape.circle,
        boxShadow: softShadow,
      ),
      child: Icon(Icons.favorite_rounded, color: Colors.white, size: size * 0.44),
    );
  }
}

List<Color> photoPalette(int i) {
  const palettes = [
    [Color(0xFFFFC9D8), Color(0xFFE85D7A)],
    [Color(0xFFFFDCC2), Color(0xFFE59A6A)],
    [Color(0xFFD8D1FF), Color(0xFF8D7AE6)],
    [Color(0xFFCFECE8), Color(0xFF5FA7A0)],
    [Color(0xFFFFD8EA), Color(0xFFD07AA8)],
    [Color(0xFFFBE2B8), Color(0xFFD3A24C)],
  ];
  return palettes[i % palettes.length];
}

class ShimmerLike extends StatefulWidget {
  const ShimmerLike({super.key, required this.child});
  final Widget child;
  @override
  State<ShimmerLike> createState() => _ShimmerLikeState();
}

class _ShimmerLikeState extends State<ShimmerLike> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) => Transform.translate(
        offset: Offset(0, math.sin(_c.value * math.pi * 2) * 4),
        child: widget.child,
      ),
    );
  }
}
