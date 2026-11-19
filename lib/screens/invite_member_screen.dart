import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class InviteMemberScreen extends StatefulWidget {
  const InviteMemberScreen({super.key});

  @override
  State<InviteMemberScreen> createState() => _InviteMemberScreenState();
}

class _InviteMemberScreenState extends State<InviteMemberScreen> {
  final _email = TextEditingController();
  String _division = 'Publikasi';
  String _role = 'Anggota divisi';
  final List<_SentInvitation> _sent = [
    _SentInvitation('Nadia Putri', 'Anggota Publikasi', 'Menunggu', '10.24', 'NP'),
    _SentInvitation('Raka Aditya', 'Koordinator Acara', 'Dikirim', 'kemarin', 'RA'),
  ];

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _sendInvite() {
    final recipient = _email.text.trim();
    if (recipient.isEmpty) {
      showSatuMessage(context, 'Masukkan email atau username.');
      return;
    }
    final name = recipient.split('@').first.replaceAll(RegExp(r'[._-]'), ' ');
    setState(() {
      _sent.insert(0, _SentInvitation(name, '$_role · $_division', 'Menunggu', 'baru saja', 'SR'));
      _email.clear();
    });
    showSatuMessage(context, 'Undangan berhasil dikirim.');
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showBack: true,
    selectedTab: SatuTab.events,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const PageHeading('Undang Anggota', bold: true),
        const SizedBox(height: 3),
        const Text('Kirim undangan ke divisi event.', style: TextStyle(color: SatuColors.muted)),
        const SizedBox(height: 12),
        SatuCard(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 328,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const FormLabel('Email atau username'),
              SizedBox(height: 44, child: TextField(controller: _email,
                decoration: const InputDecoration(isDense: true, hintText: 'nama@kampus.ac.id'))),
              const SizedBox(height: 16),
              const FormLabel('Divisi tujuan'),
              SizedBox(height: 44, child: DropdownButtonFormField<String>(
                initialValue: _division, isDense: true,
                decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
                items: const ['Publikasi', 'Acara', 'Perlengkapan', 'Dokumentasi']
                    .map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                onChanged: (v) { if (v != null) setState(() => _division = v); },
              )),
              const SizedBox(height: 16),
              const FormLabel('Pilih peran'),
              Row(children: [
                Expanded(child: _roleChoice('Anggota divisi', 'Mengerjakan tugas')),
                const SizedBox(width: 12),
                Expanded(child: _roleChoice('Koordinator', 'Mengelola divisi')),
              ]),
              const Spacer(),
              SatuButton(label: 'Kirim Undangan', onPressed: _sendInvite),
            ]),
          ),
        ),
        const SizedBox(height: 4),
        const Text('Undangan akan muncul di notifikasi penerima.', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
        const SizedBox(height: 24),
        Row(children: [
          const Expanded(child: SectionHeading('Undangan terkirim', color: SatuColors.navy)),
          TextButton(onPressed: () => Navigator.pushNamed(context, SatuRoutes.memberManagement),
            child: const Text('Lihat semua', style: TextStyle(fontSize: 12, color: SatuColors.navy))),
        ]),
        const SizedBox(height: 8),
        for (final item in _sent) ...[
          _sentCard(item),
          const SizedBox(height: 12),
        ],
      ],
    ),
  );

  Widget _roleChoice(String title, String subtitle) {
    final selected = _role == title;
    return InkWell(
      onTap: () => setState(() => _role = title),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 9),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF2FAF7) : SatuColors.white,
          border: Border.all(color: selected ? SatuColors.teal : SatuColors.line),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(children: [
          Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
              size: 16, color: selected ? SatuColors.teal : SatuColors.muted),
          const SizedBox(width: 6),
          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
            Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 10, color: SatuColors.muted)),
          ])),
        ]),
      ),
    );
  }

  Widget _sentCard(_SentInvitation item) => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: SizedBox(height: 42, child: Row(children: [
      CircleAvatar(radius: 17, backgroundColor: const Color(0xFFEAF5F2),
          child: Text(item.initials, style: const TextStyle(fontSize: 11, color: SatuColors.navy))),
      const SizedBox(width: 10),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('${item.name} · ${item.role}', maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        Text('${item.status} · ${item.time}', style: const TextStyle(fontSize: 11, color: SatuColors.muted)),
      ])),
      Container(width: 72, height: 28, alignment: Alignment.center,
        decoration: BoxDecoration(color: const Color(0xFFEAF5F2), borderRadius: BorderRadius.circular(14)),
        child: Text(item.status, style: const TextStyle(fontSize: 10, color: SatuColors.navy))),
    ])),
  );
}

class _SentInvitation {
  const _SentInvitation(this.name, this.role, this.status, this.time, this.initials);
  final String name;
  final String role;
  final String status;
  final String time;
  final String initials;
}
