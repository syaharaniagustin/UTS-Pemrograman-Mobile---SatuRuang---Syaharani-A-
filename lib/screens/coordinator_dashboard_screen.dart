import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/dashboard_role_switcher.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class CoordinatorDashboardScreen extends StatefulWidget {
  const CoordinatorDashboardScreen({super.key});

  @override
  State<CoordinatorDashboardScreen> createState() => _CoordinatorDashboardScreenState();
}

class _CoordinatorDashboardScreenState extends State<CoordinatorDashboardScreen> {
  String _division = 'Publikasi';

  static const _divisionStats = <String, (int, int, int, int)>{
    'Publikasi': (12, 7, 3, 2),
    'Acara': (10, 6, 2, 2),
    'Perlengkapan': (9, 5, 2, 2),
    'Dokumentasi': (11, 5, 3, 3),
  };

  @override
  Widget build(BuildContext context) {
    final stats = _divisionStats[_division]!;
    final total = stats.$1;
    final done = stats.$2;
    final progress = (done * 100 / total).round();
    final working = (stats.$3 * 100 / total).round();
    final notStarted = 100 - progress - working;

    return SatuRuangShell(
      selectedTab: SatuTab.dashboard,
      headerAction: const DashboardRoleSwitcher(currentRoute: SatuRoutes.dashboardCoordinator),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        children: [
          const PageHeading('Dashboard Koordinator', bold: true),
          const Text('Divisi Publikasi · Festival Kampus 2026',
              style: TextStyle(color: SatuColors.muted)),
          const SizedBox(height: 8),
          _divisionPicker(),
          const SizedBox(height: 16),
          _progressCard(total, progress, working, notStarted),
          const SizedBox(height: 20),
          _statusCard(stats),
          const SizedBox(height: 19),
          _reviewCard(),
        ],
      ),
    );
  }

  Widget _divisionPicker() => Container(
    height: 42,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(color: SatuColors.white, borderRadius: BorderRadius.circular(8)),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: _division,
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down, color: SatuColors.ink),
        items: _divisionStats.keys
            .map((name) => DropdownMenuItem(value: name, child: Text(name)))
            .toList(),
        onChanged: (value) { if (value != null) setState(() => _division = value); },
      ),
    ),
  );

  Widget _progressCard(int total, int progress, int working, int notStarted) => SatuCard(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      height: 164,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('FESTIVAL KAMPUS 2026', style: TextStyle(fontSize: 11, color: SatuColors.muted)),
          const SizedBox(height: 10),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('$total', style: const TextStyle(fontSize: 30, height: 1, fontWeight: FontWeight.w700, color: SatuColors.navy)),
            const SizedBox(width: 10),
            Padding(padding: const EdgeInsets.only(bottom: 2), child: Text('tugas di divisi $_division', style: const TextStyle(color: SatuColors.muted))),
          ]),
          const SizedBox(height: 15),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Progres keseluruhan', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
            Text('$progress%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: SatuColors.ink)),
          ]),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(height: 12, child: Row(children: [
              Expanded(flex: progress, child: Container(color: SatuColors.teal)),
              Expanded(flex: working, child: Container(color: const Color(0xFFFABA4A))),
              Expanded(flex: notStarted, child: Container(color: SatuColors.cream)),
            ])),
          ),
        ],
      ),
    ),
  );

  Widget _statusCard((int, int, int, int) stats) => SatuCard(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      height: 218,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading('Rincian status tugas', color: SatuColors.navy),
          const SizedBox(height: 8),
          _statusRow('Selesai', '${stats.$2} tugas · ${(stats.$2 * 100 / stats.$1).round()}%', SatuColors.teal),
          const Divider(height: 1, color: SatuColors.line),
          _statusRow('Sedang dikerjakan', '${stats.$3} tugas · ${(stats.$3 * 100 / stats.$1).round()}%', const Color(0xFFFABA4A)),
          const Divider(height: 1, color: SatuColors.line),
          _statusRow('Belum dimulai', '${stats.$4} tugas · ${(stats.$4 * 100 / stats.$1).round()}%', SatuColors.cream),
          const Spacer(),
          InkWell(
            onTap: () => Navigator.pushNamed(context, SatuRoutes.taskManagement),
            child: const Text('Kelola semua tugas  →', style: TextStyle(color: SatuColors.navy, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    ),
  );

  Widget _statusRow(String title, String value, Color dotColor) => SizedBox(
    height: 42,
    child: Row(children: [
      Container(width: 9, height: 9, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
      const SizedBox(width: 8),
      Expanded(child: Text(title, style: const TextStyle(fontSize: 13))),
      Text(value, style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
    ]),
  );

  Widget _reviewCard() => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: SizedBox(
      height: 60,
      child: Row(children: [
        const Expanded(child: Text('2 hasil tugas menunggu tinjauan', style: TextStyle(fontSize: 12, color: SatuColors.ink))),
        SizedBox(width: 68, child: SatuButton(label: 'Tinjau', height: 34, radius: 6,
          onPressed: () => Navigator.pushNamed(context, SatuRoutes.taskDetailCommittee))),
        const SizedBox(width: 7),
        SizedBox(width: 84, child: SatuButton(label: 'Buat', height: 34, radius: 6,
          onPressed: () => Navigator.pushNamed(context, SatuRoutes.taskManagement))),
      ]),
    ),
  );
}
