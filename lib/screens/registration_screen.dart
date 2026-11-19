import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  void _register() {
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
          'Lengkapi Informasi akun',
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
              _RegistrationField(
                label: 'Nama Lengkap',
                description: 'Nama sesuai identitas kampus',
                controller: _name,
                hintText: 'Karina Putri',
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Nama wajib diisi'
                    : null,
              ),
              const SizedBox(height: 39),
              _RegistrationField(
                label: 'Buat Password',
                description: 'Gunakan minimal 8 karakter',
                controller: _password,
                hintText: 'Buat kata sandi',
                obscureText: true,
                validator: (v) => v == null || v.length < 8
                    ? 'Minimal 8 karakter'
                    : null,
              ),
              const SizedBox(height: 40),
              _RegistrationField(
                label: 'Konfirmasi Password',
                description: 'Ulangi kata sandi Anda',
                controller: _confirmation,
                hintText: 'Konfirmasi kata sandi',
                obscureText: true,
                validator: (v) => v != _password.text
                    ? 'Password belum sama'
                    : null,
              ),
              const SizedBox(height: 39),
              SatuButton(
                label: 'Daftar',
                height: 44,
                onPressed: _register,
                border: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('Sudah punya akun?', textAlign: TextAlign.center),
        const SizedBox(height: 12),
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          onPressed: () => Navigator.pushReplacementNamed(context, SatuRoutes.login),
          child: const Text(
            'Login di sini',
            style: TextStyle(
              color: Color(0xFF25649B),
              fontSize: 16,
              height: 22 / 16,
            ),
          ),
        ),
      ],
    ),
  );
}

class _RegistrationField extends StatelessWidget {
  const _RegistrationField({
    required this.label,
    required this.description,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.obscureText = false,
  });

  final String label;
  final String description;
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?) validator;
  final bool obscureText;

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
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            validator: validator,
            decoration: InputDecoration(
              isDense: true,
              hintText: hintText,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 7,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
