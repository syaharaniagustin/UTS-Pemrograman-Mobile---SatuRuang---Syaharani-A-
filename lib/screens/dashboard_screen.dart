import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';
import 'package:flutterfun/screens/dashboard_role_switcher.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.dashboard,
    headerAction: const DashboardRoleSwitcher(currentRoute: SatuRoutes.dashboardSummary),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const PageHeading('Dashboard', bold: true),
        const SizedBox(height: 24),
        _SummaryAction(
          title: 'Buat Event',
          description: 'Mulai dengan membuat event atau bergabung lewat undangan.',
          button: 'Tambah Event baru',
          onTap: () => Navigator.pushNamed(context, SatuRoutes.eventManagement),
        ),
        const SizedBox(height: 16),
        _SummaryAction(
          title: 'Terima Undangan',
          description: 'Belum ada undangan baru. Kartu ini menampilkan undangan yang menunggumu.',
          button: 'Lihat Undangan',
          onTap: () => Navigator.pushNamed(context, SatuRoutes.invitations),
        ),
        const SizedBox(height: 16),
        _SummaryAction(
          title: 'Notifikasi Penting',
          description: 'Aktivitas dan pembaruan terbaru akan muncul di sini.',
          button: 'Lihat Notifikasi',
          onTap: () => Navigator.pushNamed(context, SatuRoutes.notifications),
        ),
      ],
    ),
  );
}

class _SummaryAction extends StatelessWidget {
  const _SummaryAction({
    required this.title,
    required this.description,
    required this.button,
    required this.onTap,
  });

  final String title;
  final String description;
  final String button;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SatuCard(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(title, color: SatuColors.navy),
        const SizedBox(height: 8),
        SizedBox(height: 42, child: Text(description, style: const TextStyle(color: SatuColors.muted, height: 1.5))),
        const SizedBox(height: 10),
        SatuButton(
          label: button,
          onPressed: onTap,
          color: SatuColors.cream,
          textColor: SatuColors.ink,
        ),
      ],
    ),
  );
}
