import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/theme/saturuang_theme.dart';
import 'package:saturuang/widgets/screen_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.auth});

  final AuthController auth;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _openingLogin = false;

  Future<void> _openLogin() async {
    if (_openingLogin) return;
    setState(() => _openingLogin = true);
    try {
      await widget.auth.waitForRestore();
      if (!mounted) return;
      if (widget.auth.status != AuthStatus.signedOut) {
        await widget.auth.logout();
      }
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, SatuRoutes.login);
    } finally {
      if (mounted) setState(() => _openingLogin = false);
    }
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showNavigation: false,
    showMenu: false,
    showNotifications: false,
    body: LayoutBuilder(
      builder: (context, constraints) {
        final scale = math.min(
          constraints.maxWidth / 412,
          constraints.maxHeight / 797,
        );
        final leftOffset = (constraints.maxWidth - 412 * scale) / 2;

        double x(double value) => leftOffset + value * scale;
        double y(double value) => value * scale;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: x(46),
              top: y(100),
              child: _CollaborationIllustration(scale: scale),
            ),
            Positioned(
              left: x(24),
              top: y(444),
              width: 364 * scale,
              child: Text(
                'SatuRuang',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: SatuColors.navy,
                  fontSize: 32 * scale,
                  height: 42 / 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              left: x(42),
              top: y(492),
              width: 328 * scale,
              child: Text(
                'Satu ruang untuk tumbuh dan berkarya bersama.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: SatuColors.ink,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Positioned(
              left: x(50),
              top: y(554),
              width: 312 * scale,
              child: Text(
                'Kelola event, bagi tugas, dan jaga koordinasi divisi dalam satu tempat.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF66757D),
                  fontSize: 13 * scale,
                  height: 20 / 13,
                ),
              ),
            ),
            Positioned(
              left: x(24),
              top: y(652),
              width: 364 * scale,
              child: SatuButton(
                label: _openingLogin ? 'Menyiapkan login...' : 'Masuk',
                height: 48 * scale,
                border: false,
                onPressed: _openingLogin ? null : _openLogin,
              ),
            ),
            Positioned(
              left: x(24),
              top: y(712),
              width: 364 * scale,
              child: SatuButton(
                label: 'Buat akun',
                height: 48 * scale,
                color: SatuColors.white,
                textColor: SatuColors.navy,
                border: false,
                onPressed: _openingLogin ? null : _openLogin,
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _CollaborationIllustration extends StatelessWidget {
  const _CollaborationIllustration({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 320 * scale,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        _shape(0, 0, 320, 320, const Color(0xFFF2FAF7), true),
        _shape(52, 62, 216, 164, SatuColors.white, false),
        _shape(86, 160, 150, 12, SatuColors.navy, false),
        _shape(88, 95, 52, 52, SatuColors.coral, true),
        _shape(177, 95, 52, 52, SatuColors.navy, true),
        _shape(99, 142, 56, 40, SatuColors.mint, false),
        _shape(167, 142, 46, 40, const Color(0xFFFAE09E), false),
        _shape(244, 28, 62, 62, SatuColors.coral, true),
        _shape(12, 214, 54, 54, SatuColors.navy, true),
      ],
    ),
  );

  Widget _shape(
    double left,
    double top,
    double width,
    double height,
    Color color,
    bool circle,
  ) => Positioned(
    left: left * scale,
    top: top * scale,
    child: Container(
      width: width * scale,
      height: height * scale,
      decoration: BoxDecoration(
        color: color,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(10 * scale),
      ),
    ),
  );
}
