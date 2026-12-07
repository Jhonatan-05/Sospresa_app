import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../core/store.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

/// Candado suave: pide una clave (p. ej. la fecha de aniversario).
class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> with SingleTickerProviderStateMixin {
  final _c = TextEditingController();
  bool _error = false;
  bool _showHint = false;
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );

  bool get _numeric => RegExp(r'^\d+$').hasMatch(store.accessCode);

  @override
  void dispose() {
    _c.dispose();
    _shake.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    if (_c.text.trim() == store.accessCode) {
      await store.unlock();
      if (mounted) context.go('/welcome');
    } else {
      setState(() => _error = true);
      _c.clear();
      _shake.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF38FA9), Color(0xFF9C3655), Color(0xFF5C1932)],
          ),
        ),
        child: Stack(children: [
          Positioned(
            top: -60,
            right: -40,
            child: Icon(Icons.favorite_rounded, size: 210, color: Colors.white.withOpacity(.07)),
          ),
          Positioned(
            bottom: -80,
            left: -50,
            child: Icon(Icons.favorite_rounded, size: 240, color: Colors.white.withOpacity(.06)),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  ShimmerLike(
                    child: Container(
                      width: 98,
                      height: 98,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.14),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(.25), width: 1.5),
                      ),
                      child: const Icon(Icons.lock_outline_rounded, size: 44, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text('Solo para ti',
                      style: AppText.title(38, color: Colors.white, w: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text('Esta sorpresa tiene nombre y apellido.',
                      textAlign: TextAlign.center,
                      style: AppText.body(13, color: Colors.white.withOpacity(.85))),
                  const SizedBox(height: 26),
                  AnimatedBuilder(
                    animation: _shake,
                    builder: (context, child) => Transform.translate(
                      offset: Offset(
                        (1 - _shake.value) * 8 * (0.5 - (_shake.value % 0.2)) * 10,
                        0,
                      ),
                      child: child,
                    ),
                    child: TextField(
                      controller: _c,
                      obscureText: true,
                      textAlign: TextAlign.center,
                      maxLength: store.accessCode.length,
                      keyboardType: _numeric ? TextInputType.number : TextInputType.text,
                      inputFormatters: _numeric
                          ? [FilteringTextInputFormatter.digitsOnly]
                          : null,
                      style: AppText.body(28, color: AppColors.deep, w: FontWeight.w700)
                          .copyWith(letterSpacing: 12),
                      onChanged: (v) {
                        if (_error) setState(() => _error = false);
                        if (v.length >= store.accessCode.length) _check();
                      },
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: Colors.white,
                        hintText: '• • • •',
                        hintStyle: AppText.body(26, color: AppColors.line).copyWith(letterSpacing: 10),
                        contentPadding: const EdgeInsets.symmetric(vertical: 18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(color: Colors.white, width: 2),
                        ),
                        errorText: _error ? 'Mmm, esa no es. ¡Inténtalo otra vez!' : null,
                        errorStyle: AppText.body(12, color: const Color(0xFFFFE1E8)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () => setState(() => _showHint = !_showHint),
                    child: Text(_showHint ? 'Ocultar pista' : 'Necesito una pista',
                        style: AppText.body(12, color: Colors.white.withOpacity(.8), w: FontWeight.w500)),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    child: _showHint
                        ? Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(store.accessHint,
                                textAlign: TextAlign.center,
                                style: AppText.body(12, color: Colors.white, height: 1.5)),
                          )
                        : const SizedBox.shrink(),
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: _check,
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.deep,
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ),
                      child: Text('Entrar',
                          style: AppText.body(16, color: AppColors.deep, w: FontWeight.w700)),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
