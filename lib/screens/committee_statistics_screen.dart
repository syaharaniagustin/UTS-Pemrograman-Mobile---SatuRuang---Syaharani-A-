import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class CommitteeStatisticsScreen extends StatelessWidget {
  const CommitteeStatisticsScreen({super.key});

  static const _divisions = <(String, int, int, int)>[
    ('Publikasi', 8, 12, 67),
    ('Acara', 7, 10, 70),
    ('Perlengkapan', 5, 9, 56),
    ('Dokumentasi', 5, 11, 45),
  ];

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showBack: true,
    selectedTab: SatuTab.events,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 20),
      children: [
        const PageHeading('Statistik Semua Divisi', bold: true),
        const SizedBox(height: 10),
        const Text('Festival Kampus 2026 · pemantauan ketua pelaksana',
            style: TextStyle(color: SatuColors.muted)),
        const SizedBox(height: 14),
        _eventSummary(),
        const SizedBox(height: 20),
        const SectionHeading('Progres per divisi', color: SatuColors.navy),
        const SizedBox(height: 2),
        const Text('Tugas selesai dari total tugas', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
        const SizedBox(height: 12),
        for (final division in _divisions) ...[
          _divisionRow(context, division),
          const SizedBox(height: 13),
        ],
      ],
    ),
  );

  Widget _eventSummary() => SatuCard(
    padding: const EdgeInsets.all(16),
    child: SizedBox(height: 122, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Text('42', style: TextStyle(fontSize: 34, height: 1, fontWeight: FontWeight.w700, color: SatuColors.navy)),
        const SizedBox(width: 8),
        const Expanded(child: Padding(padding: EdgeInsets.only(bottom: 4), child: Text('total tugas', style: TextStyle(fontSize: 12, color: SatuColors.muted)))),
        const Text('60% selesai', style: TextStyle(fontSize: 12, color: SatuColors.ink)),
      ]),
      const SizedBox(height: 8),
      ClipRRect(borderRadius: BorderRadius.circular(8), child: SizedBox(height: 12, child: Row(children: [
        Expanded(flex: 25, child: Container(color: SatuColors.teal)),
        Expanded(flex: 10, child: Container(color: const Color(0xFFFABA4A)),
        ),
        Expanded(flex: 7, child: Container(color: SatuColors.cream)),
      ]))),
      const Spacer(),
      const Row(children: [
        _LegendDot(color: SatuColors.teal, label: '25 selesai'),
        SizedBox(width: 7),
        _LegendDot(color: Color(0xFFFABA4A), label: '10 berjalan'),
        SizedBox(width: 7),
        _LegendDot(color: SatuColors.cream, label: '7 belum'),
      ]),
    ])),
  );

  Widget _divisionRow(BuildContext context, (String, int, int, int) item) => InkWell(
    borderRadius: BorderRadius.circular(8),
    onTap: () => Navigator.pushNamed(context, SatuRoutes.dashboardCoordinator),
    child: SatuCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SizedBox(height: 58, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(item.$1, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: SatuColors.ink))),
          Text('${item.$4}%', style: const TextStyle(fontSize: 13, color: SatuColors.navy, fontWeight: FontWeight.w600)),
        ]),
        Text('${item.$2} dari ${item.$3} tugas selesai', style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
        const Spacer(),
        ClipRRect(borderRadius: BorderRadius.circular(8), child: SizedBox(height: 8, child: Row(children: [
          Expanded(flex: item.$4, child: Container(color: SatuColors.teal)),
          Expanded(flex: 100 - item.$4, child: Container(color: const Color(0xFFE8F0ED))),
        ]))),
      ])),
    ),
  );
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(child: Row(children: [
    Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 5),
    Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 10, color: SatuColors.muted))),
  ]));
}
