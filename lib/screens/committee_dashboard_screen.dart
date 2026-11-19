import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';
import 'package:flutterfun/screens/dashboard_role_switcher.dart';
import 'package:flutterfun/screens/task_flow_data.dart';

class CommitteeDashboardScreen extends StatelessWidget {
  const CommitteeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.dashboard,
    headerAction: const DashboardRoleSwitcher(currentRoute: SatuRoutes.committeeDashboard),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const PageHeading('Dashboard Ketua Pelaksana', bold: true),
        const SizedBox(height: 24),
        const SectionHeading('Event yang Dikelola'),
        const SizedBox(height: 12),
        _eventCard(context),
        const SizedBox(height: 12),
        SatuButton(label: 'Mengelola Event', onPressed: () => Navigator.pushNamed(context, SatuRoutes.eventManagement)),
        const SizedBox(height: 24),
        const SectionHeading('Tugas Panitia'),
        const SizedBox(height: 4),
        const Text(
          'Pantau progres tugas anggota dan tenggat tiap divisi.',
          style: TextStyle(color: SatuColors.muted),
        ),
        const SizedBox(height: 12),
        _taskCard(context, 'Desain poster utama', 'Tenggat: 18 Nov · Nadia Putri', 'Menunggu revisi · Publikasi'),
        const SizedBox(height: 12),
        _taskCard(context, 'Susun rundown acara', 'Tenggat: 20 Nov · Karina Putri', 'Belum dikumpulkan · Acara'),
        const SizedBox(height: 12),
        SatuButton(label: 'Lihat Statistik', onPressed: () => Navigator.pushNamed(context, SatuRoutes.committeeStatistics)),
        const SizedBox(height: 24),
        const SectionHeading('Notifikasi Penting'),
        const SizedBox(height: 12),
        _notificationCard(context, 'Pengumpulan tugas baru', 'Nadia mengirim dokumentasi acara.\n10 menit lalu', 'Baca', SatuRoutes.notifications),
        const SizedBox(height: 12),
        _notificationCard(context, 'Revisi menunggu tinjauan', 'Raka memberi catatan pada desain poster.\nPerlu ditinjau hari ini.', 'Lihat Statistik', SatuRoutes.committeeStatistics),
      ],
    ),
  );

  Widget _eventCard(BuildContext context) => SatuCard(
    child: SizedBox(height: 146, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SectionHeading('Festival Kampus 2026', color: SatuColors.navy),
      const SizedBox(height: 8),
      const Text('21 November 2026 · 09.00–17.00\nAula Utama · 24 panitia · 4 divisi',
          style: TextStyle(color: SatuColors.muted, height: 1.5)),
      const Spacer(),
      SizedBox(height: 44, child: SatuButton(label: 'Lihat Detail',
        onPressed: () => Navigator.pushNamed(context, SatuRoutes.eventManagement),
        color: SatuColors.cream, textColor: SatuColors.ink)),
    ])),
  );

  Widget _taskCard(BuildContext context, String title, String due, String status) => SatuCard(
    child: SizedBox(height: 146, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SectionHeading(title, color: SatuColors.navy),
      const SizedBox(height: 8),
      Text('$due\n$status', style: const TextStyle(color: SatuColors.muted, height: 1.5)),
      const Spacer(),
      SizedBox(height: 44, child: SatuButton(label: 'Lihat Detail',
        onPressed: () {
          TaskFlowDemo.activeTask = TaskFlowDemo.tasks.firstWhere((task) => task.title == title);
          Navigator.pushNamed(context, SatuRoutes.taskDetailCommittee);
        },
        color: SatuColors.cream, textColor: SatuColors.ink)),
    ])),
  );

  Widget _notificationCard(BuildContext context, String title, String description, String action, String route) => SatuCard(
    child: SizedBox(height: 134, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SectionHeading(title, color: SatuColors.navy),
      const SizedBox(height: 8),
      Text(description, style: const TextStyle(color: SatuColors.muted, height: 1.4)),
      const Spacer(),
      SizedBox(height: 44, child: SatuButton(label: action,
        onPressed: () => Navigator.pushNamed(context, route),
        color: SatuColors.cream, textColor: SatuColors.ink)),
    ])),
  );
}
