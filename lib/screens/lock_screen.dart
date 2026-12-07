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

class _LockScreenState extends State<LockScreen> {
  final _c = TextEditingController();
  bool _error = false;

  bool get _numeric => RegExp(r'^\d+$').hasMatch(store.accessCode);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    if (_c.text.trim() == store.accessCode) {
      await store.unlock();
      if (mounted) context.go('/welcome');
    } else {
      setState(() => _error = true);
      _c.clear();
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
            colors: [Color(0xFFF58BA8), Color(0xFF7A2342)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.2), shape: BoxShape.circle),
                  child: const Icon(Icons.lock_outline, size: 44, color: Colors.white),
                ),
                const SizedBox(height: 22),
                Text('Solo para ti',
                    style: AppText.title(36, color: Colors.white, w: FontWeight.w700)),
                const SizedBox(height: 10),
                Text(store.accessHint,
                    textAlign: TextAlign.center,
                    style: AppText.body(14, color: Colors.white.withOpacity(.9))
                        .copyWith(height: 1.6)),
                const SizedBox(height: 24),
                TextField(
                  controller: _c,
                  obscureText: true,
                  textAlign: TextAlign.center,
                  maxLength: store.accessCode.length,
                  keyboardType: _numeric ? TextInputType.number : TextInputType.text,
                  inputFormatters:
                      _numeric ? [FilteringTextInputFormatter.digitsOnly] : null,
                  style: AppText.body(28, color: AppColors.deep, w: FontWeight.w600)
                      .copyWith(letterSpacing: 10),
                  onChanged: (v) {
                    if (_error) setState(() => _error = false);
                    if (v.length >= store.accessCode.length) _check();
                  },
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Colors.white,
                    hintText: '••••',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 22,
                  child: _error
                      ? Text('Mmm, esa no es. ¡Inténtalo otra vez, mi amor!',
                          style: AppText.body(13, color: Colors.white))
                      : null,
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    onPressed: _check,
                    style: FilledButton.styleFrom(
                        backgroundColor: Colors.white, shape: const StadiumBorder()),
                    child: Text('Entrar',
                        style: AppText.body(16, color: AppColors.deep, w: FontWeight.w600)),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
