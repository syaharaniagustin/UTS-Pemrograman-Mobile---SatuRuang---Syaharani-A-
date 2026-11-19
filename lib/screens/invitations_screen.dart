import 'package:flutter/material.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class InvitationsScreen extends StatelessWidget {
  const InvitationsScreen({super.key});

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showNavigation: false,
    showMenu: false,
    showNotifications: true,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
      children: [
        const Text(
          'Undangan untukmu',
          style: TextStyle(
            color: SatuColors.navy,
            fontSize: 26,
            height: 36 / 26,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Text(
          'Pilih peran yang ingin kamu ambil.',
          style: TextStyle(color: Color(0xFF66757D), fontSize: 14, height: 20 / 14),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: 100,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: SatuColors.navy,
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              '2 undangan',
              style: TextStyle(color: SatuColors.white, fontSize: 12),
            ),
          ),
        ),
        const SizedBox(height: 18),
        _InvitationCard(
          height: 224,
          kind: 'UNDANGAN DIVISI',
          role: 'Jadi Anggota Divisi',
          division: 'Publikasi \u00B7 Festival Kampus 2026',
          initials: 'RA',
          inviter: 'Raka mengundangmu',
          detail: 'Berlaku sampai 18 Nov 2026',
          onAccept: () => showSatuMessage(context, 'Undangan anggota diterima.'),
          onDecline: () => showSatuMessage(context, 'Undangan anggota ditolak.'),
        ),
        const SizedBox(height: 16),
        _InvitationCard(
          height: 246,
          kind: 'UNDANGAN KOORDINATOR',
          role: 'Jadi Koordinator Divisi',
          division: 'Acara \u00B7 Festival Kampus 2026',
          initials: 'DN',
          inviter: 'Dina mengundangmu',
          detail: 'Kelola anggota, tugas, dan jadwal divisi.',
          onAccept: () => showSatuMessage(context, 'Undangan koordinator diterima.'),
          onDecline: () => showSatuMessage(context, 'Undangan koordinator ditolak.'),
        ),
        const SizedBox(height: 18),
        Container(
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFFF2FAF7),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Text(
            'Undangan yang diterima akan muncul di dashboard.',
            textAlign: TextAlign.center,
            style: TextStyle(color: SatuColors.navy, fontSize: 12),
          ),
        ),
      ],
    ),
  );
}

class _InvitationCard extends StatelessWidget {
  const _InvitationCard({
    required this.height,
    required this.kind,
    required this.role,
    required this.division,
    required this.initials,
    required this.inviter,
    required this.detail,
    required this.onAccept,
    required this.onDecline,
  });

  final double height;
  final String kind;
  final String role;
  final String division;
  final String initials;
  final String inviter;
  final String detail;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    decoration: BoxDecoration(
      color: SatuColors.white,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Stack(
      children: [
        Positioned(
          left: 18,
          top: 16,
          child: Text(
            kind,
            style: const TextStyle(
              color: SatuColors.coral,
              fontSize: 11,
              letterSpacing: 0.7,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Positioned(
          left: 18,
          top: 42,
          child: Text(
            role,
            style: const TextStyle(
              color: SatuColors.navy,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Positioned(
          left: 18,
          top: 72,
          child: Text(
            division,
            style: const TextStyle(color: SatuColors.ink, fontSize: 13),
          ),
        ),
        Positioned(
          left: 18,
          top: 102,
          child: CircleAvatar(
            radius: 17,
            backgroundColor: const Color(0xFFF2FAF7),
            child: Text(
              initials,
              style: const TextStyle(
                color: SatuColors.navy,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Positioned(
          left: 60,
          top: 104,
          child: Text(
            inviter,
            style: const TextStyle(color: SatuColors.ink, fontSize: 13),
          ),
        ),
        Positioned(
          left: 18,
          top: height == 224 ? 146 : 148,
          child: SizedBox(
            width: 310,
            child: Text(
              detail,
              style: const TextStyle(color: Color(0xFF66757D), fontSize: 12),
            ),
          ),
        ),
        Positioned(
          left: 18,
          top: height == 224 ? 180 : 190,
          child: SizedBox(
            width: 190,
            height: 34,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: SatuColors.coral,
                foregroundColor: SatuColors.white,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onPressed: onAccept,
              child: const Text('Terima undangan', style: TextStyle(fontSize: 14)),
            ),
          ),
        ),
        Positioned(
          left: 220,
          top: height == 224 ? 180 : 190,
          width: 100,
          height: 34,
          child: TextButton(
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF66757D),
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: onDecline,
            child: const Text('Tolak', style: TextStyle(fontSize: 14)),
          ),
        ),
      ],
    ),
  );
}
