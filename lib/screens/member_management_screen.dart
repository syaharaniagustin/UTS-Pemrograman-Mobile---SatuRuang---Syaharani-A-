import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class MemberManagementScreen extends StatefulWidget {
  const MemberManagementScreen({super.key});

  @override
  State<MemberManagementScreen> createState() => _MemberManagementScreenState();
}

class _MemberManagementScreenState extends State<MemberManagementScreen> {
  String _division = 'Semua divisi';
  final List<_Member> _members = const [
    _Member('Nadia Putri', 'Koordinator', 'Publikasi', 'nadia.putri@kampus.ac.id', 'NP'),
    _Member('Karina Putri', 'Anggota', 'Publikasi', 'karina.putri@kampus.ac.id', 'KP'),
    _Member('Jeno Pratama', 'Anggota', 'Perlengkapan', 'jeno.pratama@kampus.ac.id', 'JP'),
  ];

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showBack: true,
    selectedTab: SatuTab.events,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const PageHeading('Anggota & Peran', bold: true),
        const SizedBox(height: 3),
        const Text('Festival Kampus 2026 · 24 panitia · 4 divisi', style: TextStyle(color: SatuColors.muted)),
        const SizedBox(height: 12),
        SatuCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: SizedBox(height: 66, child: Row(children: [
            const Text('24', style: TextStyle(fontSize: 32, height: 1, fontWeight: FontWeight.w700, color: SatuColors.navy)),
            const SizedBox(width: 8),
            const Expanded(child: Text('anggota aktif\n4 divisi', style: TextStyle(fontSize: 13, color: SatuColors.muted, height: 1.45))),
            SizedBox(width: 126, height: 42, child: SatuButton(label: 'Undang Anggota', height: 42, radius: 6,
              onPressed: () => Navigator.pushNamed(context, SatuRoutes.inviteMember))),
          ])),
        ),
        const SizedBox(height: 24),
        Row(children: [
          const Expanded(child: SectionHeading('Anggota divisi', color: SatuColors.navy)),
          DropdownButtonHideUnderline(child: DropdownButton<String>(
            value: _division, isDense: true,
            items: const ['Semua divisi', 'Publikasi', 'Acara', 'Perlengkapan', 'Dokumentasi']
              .map((d) => DropdownMenuItem(value: d, child: Text(d, style: const TextStyle(fontSize: 12)))).toList(),
            onChanged: (v) { if (v != null) setState(() => _division = v); },
          )),
        ]),
        const SizedBox(height: 8),
        for (final member in _members.where((m) => _division == 'Semua divisi' || m.division == _division)) ...[
          _memberCard(member),
          const SizedBox(height: 13),
        ],
      ],
    ),
  );

  Widget _memberCard(_Member m) => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: SizedBox(height: 58, child: Row(children: [
      CircleAvatar(radius: 21, backgroundColor: const Color(0xFFEAF5F2),
        child: Text(m.initials, style: const TextStyle(color: SatuColors.navy, fontSize: 12, fontWeight: FontWeight.w600))),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(m.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: SatuColors.ink)),
        Text('${m.role} · ${m.division}', style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
        Text(m.email, style: const TextStyle(fontSize: 11, color: SatuColors.muted)),
      ])),
    ])),
  );
}

class _Member {
  const _Member(this.name, this.role, this.division, this.email, this.initials);
  final String name;
  final String role;
  final String division;
  final String email;
  final String initials;
}
