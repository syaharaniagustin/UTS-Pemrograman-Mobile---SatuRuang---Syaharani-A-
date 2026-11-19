import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => SatuRuangShell(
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
                child: Icon(Icons.person_outline, color: SatuColors.white, size: 28),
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
          label: 'Keluar Akun',
          color: SatuColors.cream,
          textColor: SatuColors.ink,
          border: false,
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            SatuRoutes.login,
            (_) => false,
          ),
        ),
      ],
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
