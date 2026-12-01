import 'package:flutter/material.dart';

import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/theme/saturuang_theme.dart';
import 'package:saturuang/widgets/screen_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.auth});

  final AuthController auth;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    widget.auth.addListener(_handleAuthChange);
  }

  @override
  void didUpdateWidget(covariant ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.auth != widget.auth) {
      oldWidget.auth.removeListener(_handleAuthChange);
      widget.auth.addListener(_handleAuthChange);
    }
  }

  @override
  void dispose() {
    widget.auth.removeListener(_handleAuthChange);
    super.dispose();
  }

  void _handleAuthChange() {
    if (widget.auth.status != AuthStatus.signedOut) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        SatuRoutes.login,
        (_) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.auth,
    builder: (context, _) => SatuRuangShell(
      selectedTab: SatuTab.profile,
      body: standardPage(
        'Profil',
        [
          SatuCard(
            radius: 8,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: SatuColors.coral,
                  child: Icon(
                    Icons.person_outline,
                    color: SatuColors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text(
                    'Karina',
                    style: TextStyle(
                      fontSize: 16,
                      color: SatuColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SizedBox(
            height: 24,
            child: Align(
              alignment: Alignment.centerLeft,
              child: SectionHeading('Informasi Akun & Panitia'),
            ),
          ),
          const SizedBox(height: 12),
          const _ProfileInfoRow('Email', 'karina@kampus.ac.id'),
          const _ProfileInfoRow('Peran', 'Anggota Divisi'),
          const SizedBox(height: 24),
          SatuButton(
            label: 'Edit Profil',
            border: false,
            onPressed: () => showSatuMessage(context, 'Profil siap diperbarui.'),
          ),
          const SizedBox(height: 12),
          SatuButton(
            label: widget.auth.busy ? 'Keluar...' : 'Keluar Akun',
            color: SatuColors.cream,
            textColor: SatuColors.ink,
            border: false,
            onPressed: widget.auth.busy ? null : widget.auth.logout,
          ),
        ],
      ),
    ),
  );
}

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 52,
    child: Row(
      children: [
        SizedBox(
          width: 90,
          child: Text(label, style: const TextStyle(fontSize: 14)),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 14, color: SatuColors.muted),
          ),
        ),
      ],
    ),
  );
}
