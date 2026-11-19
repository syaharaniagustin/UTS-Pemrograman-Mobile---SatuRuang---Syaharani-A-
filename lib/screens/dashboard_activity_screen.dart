import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';
import 'package:flutterfun/screens/dashboard_role_switcher.dart';
import 'package:flutterfun/screens/task_flow_data.dart';

class DashboardActivityScreen extends StatelessWidget {
  const DashboardActivityScreen({super.key});

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.dashboard,
    headerAction: const DashboardRoleSwitcher(currentRoute: SatuRoutes.dashboard),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const PageHeading('Dashboard', bold: true),
        const SizedBox(height: 24),
        const SectionHeading('Ringkasan', color: SatuColors.navy),
        const SizedBox(height: 12),
        _ActionCard(
          title: 'Tugas Hari Ini',
          description: '2 tugas perlu diselesaikan minggu ini.',
          action: 'Lihat Tugas',
          onTap: () => Navigator.pushNamed(context, SatuRoutes.tasks),
        ),
        const SizedBox(height: 16),
        _ActionCard(
          title: 'Tugas Terbaru',
          description: 'Desain poster utama · tenggat 18 Nov',
          action: 'Lihat Detail Tugas',
          onTap: () {
            TaskFlowDemo.activeTask = TaskFlowDemo.tasks.firstWhere((task) => task.title == 'Susun rundown acara');
            Navigator.pushNamed(context, SatuRoutes.taskDetailMember);
          },
        ),
        const SizedBox(height: 16),
        _ActionCard(
          title: 'Notifikasi Penting',
          description: 'Revisi desain poster menunggu perhatianmu.',
          action: 'Lihat Notifikasi',
          onTap: () => Navigator.pushNamed(context, SatuRoutes.notifications),
        ),
        const SizedBox(height: 24),
        const SectionHeading('Aktivitas Cepat'),
        const SizedBox(height: 12),
        _ActionCard(
          title: 'Chat Divisi Publikasi',
          description: '3 pesan baru dari grup Divisi Publikasi',
          action: 'Akses Chat',
          accent: true,
          onTap: () => Navigator.pushNamed(context, SatuRoutes.chat),
        ),
      ],
    ),
  );
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.title,
    required this.description,
    required this.action,
    required this.onTap,
    this.accent = false,
  });

  final String title;
  final String description;
  final String action;
  final VoidCallback onTap;
  final bool accent;

  @override
  Widget build(BuildContext context) => SatuCard(
    child: SizedBox(
      height: 113,
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24, child: SectionHeading(title, color: SatuColors.navy)),
        const SizedBox(height: 4),
        SizedBox(height: 21, child: Text(description, style: const TextStyle(color: SatuColors.muted))),
        const Spacer(),
        SizedBox(height: 44, child: SatuButton(
          label: action,
          onPressed: onTap,
          color: accent ? SatuColors.coral : SatuColors.cream,
          textColor: accent ? SatuColors.white : SatuColors.ink,
        )),
      ],
    )),
  );
}
