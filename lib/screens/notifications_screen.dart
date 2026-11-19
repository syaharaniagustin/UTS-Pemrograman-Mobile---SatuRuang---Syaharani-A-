import 'package:flutter/material.dart';
import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _showUnreadOnly = false;
  final Set<int> _unread = {0, 1, 2, 3, 4};

  static const _notices = <({
    String symbol,
    String title,
    String message,
    String time,
    Color iconColor,
  })>[
    (
      symbol: '\u2709',
      title: 'Undangan divisi baru',
      message: 'Raka mengundangmu ke Divisi Publikasi.',
      time: '10 menit lalu',
      iconColor: SatuColors.coral,
    ),
    (
      symbol: '\u2713',
      title: 'Tugas baru untukmu',
      message: 'Buat konsep konten Festival Kampus.',
      time: '1 jam lalu',
      iconColor: Color(0xFFFABA4A),
    ),
    (
      symbol: '\u21BB',
      title: 'Ada revisi tugas',
      message: 'Koordinator memberi catatan pada desain poster.',
      time: '3 jam lalu',
      iconColor: Color(0xFFC9BAED),
    ),
    (
      symbol: '\u2191',
      title: 'Tugas anggota dikumpulkan',
      message: 'Khusus koordinator \u00B7 Nadia mengirim tugas.',
      time: 'Hari ini \u00B7 09.12',
      iconColor: Color(0xFFF2FAF7),
    ),
    (
      symbol: '\u25A6',
      title: 'Pengingat event',
      message: 'Rapat divisi dimulai besok pukul 19.00.',
      time: 'Kemarin \u00B7 18.30',
      iconColor: Color(0xFFF2FAF7),
    ),
  ];

  void _markAllRead() => setState(_unread.clear);

  @override
  Widget build(BuildContext context) {
    final visible = <(int, ({
      String symbol,
      String title,
      String message,
      String time,
      Color iconColor,
    }))>[];
    for (var i = 0; i < _notices.length; i++) {
      if (!_showUnreadOnly || _unread.contains(i)) {
        visible.add((i, _notices[i]));
      }
    }
    final today = visible.where((item) => item.$1 < 4).toList();
    final yesterday = visible.where((item) => item.$1 == 4).toList();

    return SatuRuangShell(
      selectedTab: SatuTab.dashboard,
      showMenu: false,
      showNotifications: true,
      navigationBar: const _NotificationsNavigation(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        children: [
          SizedBox(
            height: 36,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Notifikasi',
                  style: TextStyle(
                    color: SatuColors.navy,
                    fontSize: 26,
                    height: 36 / 26,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  width: 98,
                  height: 28,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: SatuColors.white,
                      foregroundColor: SatuColors.navy,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: _markAllRead,
                    child: const Text('Tandai dibaca', style: TextStyle(fontSize: 11)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: [
              _NoticeFilter(
                label: 'Semua',
                width: 75,
                selected: !_showUnreadOnly,
                onTap: () => setState(() => _showUnreadOnly = false),
              ),
              const SizedBox(width: 9),
              _NoticeFilter(
                label: 'Belum dibaca',
                width: 112,
                selected: _showUnreadOnly,
                onTap: () => setState(() => _showUnreadOnly = true),
              ),
            ],
          ),
          const SizedBox(height: 17),
          if (today.isNotEmpty) ...[
            const Text(
              'Hari ini',
              style: TextStyle(
                color: SatuColors.navy,
                fontSize: 16,
                height: 21 / 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 7),
            for (final item in today) ...[
              _NoticeCard(
                notice: item.$2,
                unread: _unread.contains(item.$1),
                onTap: item.$1 == 0
                    ? () => Navigator.pushNamed(context, SatuRoutes.invitations)
                    : null,
              ),
              if (item != today.last) const SizedBox(height: 12),
            ],
          ],
          if (yesterday.isNotEmpty) ...[
            const SizedBox(height: 23),
            const Text(
              'Kemarin',
              style: TextStyle(
                color: SatuColors.navy,
                fontSize: 16,
                height: 21 / 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 7),
            for (final item in yesterday)
              _NoticeCard(
                notice: item.$2,
                unread: _unread.contains(item.$1),
              ),
          ],
        ],
      ),
    );
  }
}

class _NotificationsNavigation extends StatelessWidget {
  const _NotificationsNavigation();

  static const items = <(String, String, String)>[
    ('\u2302', 'Dashboard', SatuRoutes.dashboard),
    ('\u25A4', 'Tugas', SatuRoutes.tasks),
    ('\u25A6', 'Event', SatuRoutes.calendar),
    ('\u25CC', 'Chat', SatuRoutes.chat),
    ('\u25CB', 'Profil', SatuRoutes.profile),
  ];

  @override
  Widget build(BuildContext context) => Container(
    height: 84,
    color: SatuColors.mint,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    child: Row(
      children: [
        for (var index = 0; index < items.length; index++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: index == items.length - 1 ? 0 : 1),
              child: InkWell(
                borderRadius: BorderRadius.circular(4),
                onTap: () => Navigator.pushReplacementNamed(
                  context,
                  items[index].$3,
                ),
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: index == 0 ? SatuColors.navy : SatuColors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        items[index].$1,
                        style: TextStyle(
                          color: index == 0 ? SatuColors.white : SatuColors.ink,
                          fontSize: 20,
                          height: 27 / 20,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index].$2,
                        style: TextStyle(
                          color: index == 0 ? SatuColors.white : SatuColors.ink,
                          fontSize: 11,
                          height: 18 / 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class _NoticeFilter extends StatelessWidget {
  const _NoticeFilter({
    required this.label,
    required this.width,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final double width;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    height: 30,
    child: Material(
      color: selected ? SatuColors.navy : SatuColors.white,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: selected ? SatuColors.white : SatuColors.ink,
              fontSize: 12,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    ),
  );
}

class _NoticeCard extends StatelessWidget {
  const _NoticeCard({
    required this.notice,
    required this.unread,
    this.onTap,
  });

  final ({
    String symbol,
    String title,
    String message,
    String time,
    Color iconColor,
  }) notice;
  final bool unread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 82,
    child: Material(
      color: SatuColors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 9, 9, 8),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: notice.iconColor,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  notice.symbol,
                  style: const TextStyle(
                    color: SatuColors.navy,
                    fontSize: 19,
                    height: 25 / 19,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      notice.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: SatuColors.navy,
                        fontSize: 14,
                        height: 20 / 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      notice.message,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: SatuColors.ink,
                        fontSize: 12,
                        height: 18 / 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notice.time,
                      style: const TextStyle(
                        color: Color(0xFF66757D),
                        fontSize: 11,
                        height: 18 / 11,
                      ),
                    ),
                  ],
                ),
              ),
              if (unread) ...[
                const SizedBox(width: 9),
                Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: SatuColors.coral,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    ),
  );
}
