import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/theme/saturuang_theme.dart';
import 'package:saturuang/widgets/screen_widgets.dart';
import 'package:saturuang/widgets/google_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.auth});

  final AuthController auth;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _navigating = false;

  @override
  void initState() {
    super.initState();
    widget.auth.addListener(_handleAuthChange);
    _handleAuthChange();
  }

  @override
  void didUpdateWidget(covariant LoginScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.auth != widget.auth) {
      oldWidget.auth.removeListener(_handleAuthChange);
      widget.auth.addListener(_handleAuthChange);
      _handleAuthChange();
    }
  }

  @override
  void dispose() {
    widget.auth.removeListener(_handleAuthChange);
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _handleAuthChange() {
    final route = switch (widget.auth.status) {
      AuthStatus.profileIncomplete => SatuRoutes.registration,
      AuthStatus.signedIn => SatuRoutes.dashboard,
      _ => null,
    };
    if (route == null || _navigating) return;
    _navigating = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, route, (_) => false);
    });
  }

  Widget _googleSignInButton() {
    if (kIsWeb) {
      return FutureBuilder<void>(
        future: widget.auth.prepareGoogle(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Text(
              'Google Sign-In gagal disiapkan.',
              textAlign: TextAlign.center,
            );
          }
          if (snapshot.connectionState != ConnectionState.done ||
              widget.auth.busy) {
            return const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            );
          }
          return Center(child: buildWebGoogleButton());
        },
      );
    }

    return SizedBox(
      height: 44,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: SatuColors.white,
          foregroundColor: const Color(0xFF303030),
          side: const BorderSide(color: SatuColors.line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: widget.auth.busy ? null : widget.auth.signInWithGoogle,
        child: widget.auth.busy
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'G',
                    style: TextStyle(
                      color: Color(0xFF4285F4),
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 12),
                  Flexible(child: Text('Lanjutkan dengan Google')),
                ],
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.auth,
    builder: (context, _) => SatuRuangShell(
      showNavigation: false,
      showMenu: false,
      showNotifications: false,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 32),
        children: [
          const Text(
            'Masuk ke SatuRuang',
            style: TextStyle(
              color: SatuColors.navy,
              fontSize: 26,
              height: 1.25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Login email/password belum terhubung. Gunakan Google untuk masuk.',
            style: TextStyle(color: SatuColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _LoginField(
                label: 'Email atau Username',
                description: 'Email kampus atau username SatuRuang',
                child: TextFormField(
                  controller: _email,
                  enabled: false,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'karina@kampus.ac.id',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _LoginField(
                label: 'Password',
                description: 'Gunakan kata sandi akun Anda',
                child: TextFormField(
                  controller: _password,
                  enabled: false,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: 'Masukkan kata sandi',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          _googleSignInButton(),
          if (widget.auth.message != null) ...[
            const SizedBox(height: 12),
            Text(
              widget.auth.message!,
              style: const TextStyle(color: SatuColors.coral),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 21),
          SizedBox(
            height: 89,
            child: Center(
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () =>
                    Navigator.pushNamed(context, SatuRoutes.registration),
                child: const Text(
                  'Daftar Sekarang',
                  style: TextStyle(
                    color: SatuColors.link,
                    fontSize: 16,
                    height: 22 / 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _LoginField extends StatelessWidget {
  const _LoginField({
    required this.label,
    required this.description,
    required this.child,
  });

  final String label;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 70,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: SatuColors.navy,
            fontSize: 14,
            height: 1.4,
          ),
        ),
        Text(
          description,
          style: const TextStyle(
            color: SatuColors.muted,
            fontSize: 11,
            height: 1.2,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        SizedBox(
          height: 34,
          child: Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: Theme.of(context).inputDecorationTheme
                  .copyWith(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                  ),
            ),
            child: child,
          ),
        ),
      ],
    ),
  );
}
