import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pushReplacementNamed(context, SatuRoutes.dashboard);
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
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
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _LoginField(
                label: 'Email atau Username',
                description: 'Email kampus atau username SatuRuang',
                child: TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: 'karina@kampus.ac.id'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Masukkan email atau username'
                      : null,
                ),
              ),
              const SizedBox(height: 24),
              _LoginField(
                label: 'Password',
                description: 'Gunakan kata sandi akun Anda',
                child: TextFormField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(hintText: 'Masukkan kata sandi'),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Masukkan password'
                      : null,
                ),
              ),
              const SizedBox(height: 24),
              SatuButton(label: 'Masuk', onPressed: _signIn),
            ],
          ),
        ),
        const SizedBox(height: 22),
        SizedBox(
          height: 44,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              backgroundColor: SatuColors.white,
              foregroundColor: const Color(0xFF303030),
              side: const BorderSide(color: SatuColors.line),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              SatuRoutes.dashboard,
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('G', style: TextStyle(color: Color(0xFF4285F4), fontSize: 20, fontWeight: FontWeight.w700)),
                SizedBox(width: 12),
                Text('Lanjutkan dengan Google'),
              ],
            ),
          ),
        ),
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
              onPressed: () => Navigator.pushNamed(context, SatuRoutes.registration),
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
        Text(label, style: const TextStyle(color: SatuColors.navy, fontSize: 14, height: 1.4)),
        Text(description, style: const TextStyle(color: SatuColors.muted, fontSize: 11, height: 1.2), maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(height: 2),
        SizedBox(
          height: 34,
          child: Theme(
            data: Theme.of(context).copyWith(
              inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              ),
            ),
            child: child,
          ),
        ),
      ],
    ),
  );
}
