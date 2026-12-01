import 'package:flutter/material.dart';

import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/theme/saturuang_theme.dart';
import 'package:saturuang/widgets/screen_widgets.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key, required this.auth});

  final AuthController auth;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullName;
  late final TextEditingController _phoneNumber;
  bool _navigating = false;

  @override
  void initState() {
    super.initState();
    _fullName = TextEditingController(
      text: widget.auth.profile?.fullName ?? widget.auth.user?.name ?? '',
    );
    _phoneNumber = TextEditingController(
      text: widget.auth.profile?.phoneNumber ?? '',
    );
    widget.auth.addListener(_handleAuthChange);
    _handleAuthChange();
  }

  @override
  void dispose() {
    widget.auth.removeListener(_handleAuthChange);
    _fullName.dispose();
    _phoneNumber.dispose();
    super.dispose();
  }

  void _handleAuthChange() {
    if (widget.auth.status != AuthStatus.signedIn || _navigating) return;
    _navigating = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        SatuRoutes.dashboard,
        (_) => false,
      );
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await widget.auth.completeProfile(
      fullName: _fullName.text.trim(),
      phoneNumber: _phoneNumber.text.trim(),
    );
  }

  Future<void> _returnToLogin() async {
    await widget.auth.logout();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, SatuRoutes.login, (_) => false);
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
            'Lengkapi Profil',
            style: TextStyle(
              color: SatuColors.navy,
              fontSize: 26,
              height: 1.25,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 24),
          if (widget.auth.status != AuthStatus.profileIncomplete) ...[
            const Text(
              'Masuk dengan Google terlebih dahulu untuk melengkapi akun.',
              style: TextStyle(color: SatuColors.muted, fontSize: 14),
            ),
            const SizedBox(height: 24),
            SatuButton(
              label: 'Masuk dengan Google',
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                SatuRoutes.login,
                (_) => false,
              ),
            ),
          ] else ...[
            if (widget.auth.user?.email != null) ...[
              Text(
                'Akun ${widget.auth.user!.email}',
                style: const TextStyle(color: SatuColors.muted, fontSize: 14),
              ),
              const SizedBox(height: 20),
            ],
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _ProfileField(
                    label: 'Nama Lengkap',
                    description: 'Nama yang akan digunakan di SatuRuang',
                    controller: _fullName,
                    hintText: 'Masukkan nama lengkap',
                    validator: (value) {
                      if ((value?.trim().length ?? 0) < 2) {
                        return 'Masukkan nama lengkap';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  _ProfileField(
                    label: 'Nomor HP',
                    description: 'Nomor yang bisa dihubungi',
                    controller: _phoneNumber,
                    hintText: 'Contoh: 081234567890',
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      final phone = value?.trim() ?? '';
                      final digits = phone.replaceAll(RegExp(r'\D'), '');
                      if (!RegExp(r'^[+0-9(). -]+$').hasMatch(phone) ||
                          digits.length < 8 ||
                          digits.length > 15) {
                        return 'Masukkan nomor HP yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  if (widget.auth.message != null) ...[
                    Text(
                      'Profil belum berhasil disimpan. '
                      '${widget.auth.message}',
                      style: const TextStyle(color: SatuColors.coral),
                    ),
                    const SizedBox(height: 12),
                  ],
                  SatuButton(
                    label: 'Simpan Profil',
                    height: 44,
                    onPressed: widget.auth.busy ? null : _submit,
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
              onPressed: widget.auth.busy ? null : _returnToLogin,
              child: const Text(
                'Keluar dan kembali ke login',
                style: TextStyle(
                  color: Color(0xFF25649B),
                  fontSize: 16,
                  height: 22 / 16,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.label,
    required this.description,
    required this.controller,
    required this.hintText,
    required this.validator,
    this.keyboardType,
  });

  final String label;
  final String description;
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) => Column(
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
      const SizedBox(height: 4),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          isDense: true,
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
        ),
      ),
    ],
  );
}
