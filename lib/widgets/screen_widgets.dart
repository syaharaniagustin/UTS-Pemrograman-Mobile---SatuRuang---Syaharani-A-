import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';

enum SatuTab { dashboard, tasks, events, chat, profile }

class SatuRuangShell extends StatelessWidget {
  const SatuRuangShell({
    super.key,
    required this.body,
    this.selectedTab,
    this.showNavigation = true,
    this.showBack = false,
    this.showMenu = true,
    this.showNotifications = true,
    this.navigationBar,
    this.headerAction,
    this.title = 'SatuRuang',
  });

  final Widget body;
  final SatuTab? selectedTab;
  final bool showNavigation;
  final bool showBack;
  final bool showMenu;
  final bool showNotifications;
  final Widget? navigationBar;
  final Widget? headerAction;
  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: SatuColors.mint,
    body: Column(
      children: [
        const PhoneStatusBar(),
        _AppHeader(
          title: title,
          showBack: showBack,
          showMenu: showMenu,
          showNotifications: showNotifications,
          headerAction: headerAction,
        ),
        Expanded(child: body),
        if (showNavigation)
          navigationBar ?? BottomNavigationBarSatu(selectedTab: selectedTab),
        const HomeIndicator(),
      ],
    ),
  );
}

class PhoneStatusBar extends StatelessWidget {
  const PhoneStatusBar({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 32,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '9:41',
            style: TextStyle(color: SatuColors.ink, fontSize: 11, fontWeight: FontWeight.w600),
          ),
          Row(
            children: [
              const Icon(Icons.signal_cellular_4_bar, size: 13, color: SatuColors.muted),
              const SizedBox(width: 4),
              const Icon(Icons.wifi, size: 13, color: SatuColors.muted),
              const SizedBox(width: 4),
              Container(
                width: 20,
                height: 9,
                decoration: BoxDecoration(
                  border: Border.all(color: SatuColors.muted, width: 1),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 13,
                    height: 5,
                    margin: const EdgeInsets.only(left: 1),
                    color: SatuColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _AppHeader extends StatelessWidget {
  const _AppHeader({
    required this.title,
    required this.showBack,
    required this.showMenu,
    required this.showNotifications,
    required this.headerAction,
  });

  final String title;
  final bool showBack;
  final bool showMenu;
  final bool showNotifications;
  final Widget? headerAction;

  static const _destinations = <String, String>{
    'Dashboard Panitia': SatuRoutes.committeeDashboard,
    'Ringkasan Dashboard': SatuRoutes.dashboardSummary,
    'Kelola Tugas': SatuRoutes.taskManagement,
    'Kelola Event': SatuRoutes.eventManagement,
    'Kelola Anggota': SatuRoutes.memberManagement,
  };

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 64,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          if (showBack) ...[
            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: const Icon(Icons.arrow_back, size: 22, color: SatuColors.ink),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: SatuColors.navy,
                fontSize: 21,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ?headerAction,
          if (showNotifications)
            IconButton(
              tooltip: 'Notifikasi',
              onPressed: () => Navigator.pushNamed(context, SatuRoutes.notifications),
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.notifications, color: SatuColors.navy, size: 20),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: SatuColors.coral,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else if (showMenu)
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_horiz, color: SatuColors.navy),
              tooltip: 'Menu SatuRuang',
              onSelected: (route) => Navigator.pushNamed(context, route),
              itemBuilder: (context) => _destinations.entries
                  .map((entry) => PopupMenuItem<String>(value: entry.value, child: Text(entry.key)))
                  .toList(),
            ),
        ],
      ),
    ),
  );
}

class BottomNavigationBarSatu extends StatelessWidget {
  const BottomNavigationBarSatu({super.key, required this.selectedTab});
  final SatuTab? selectedTab;

  static const _items = <(SatuTab, String, IconData, String)>[
    (SatuTab.dashboard, 'Dashboard', Icons.dashboard_outlined, SatuRoutes.dashboard),
    (SatuTab.tasks, 'Tugas', Icons.checklist, SatuRoutes.tasks),
    (SatuTab.events, 'Event', Icons.calendar_month_outlined, SatuRoutes.calendar),
    (SatuTab.chat, 'Chat', Icons.chat_bubble_outline, SatuRoutes.chat),
    (SatuTab.profile, 'Profil', Icons.person_outline, SatuRoutes.profile),
  ];

  @override
  Widget build(BuildContext context) => Container(
    height: 84,
    color: SatuColors.mint,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    child: Row(
      children: [
        for (final item in _items)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: InkWell(
                borderRadius: BorderRadius.circular(4),
                onTap: () => Navigator.pushReplacementNamed(context, item.$4),
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: item.$1 == selectedTab ? SatuColors.navy : SatuColors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$3,
                        size: 20,
                        color: item.$1 == selectedTab ? SatuColors.white : SatuColors.ink,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.$2,
                        style: TextStyle(
                          fontSize: 11,
                          color: item.$1 == selectedTab ? SatuColors.white : SatuColors.ink,
                          fontWeight: item.$1 == selectedTab ? FontWeight.w600 : FontWeight.w400,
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

class HomeIndicator extends StatelessWidget {
  const HomeIndicator({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 24,
    child: Center(
      child: Container(
        width: 108,
        height: 4,
        decoration: BoxDecoration(color: SatuColors.ink, borderRadius: BorderRadius.circular(4)),
      ),
    ),
  );
}

Widget standardPage(String title, List<Widget> children, {bool boldTitle = false}) => ListView(
  padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
  children: [
    PageHeading(title, bold: boldTitle),
    const SizedBox(height: 24),
    ...children,
  ],
);

class PageHeading extends StatelessWidget {
  const PageHeading(this.title, {super.key, this.bold = false});
  final String title;
  final bool bold;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: TextStyle(
      color: SatuColors.ink,
      fontSize: 26,
      height: 1.25,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
    ),
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.color = SatuColors.ink});
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w600),
  );
}

class SatuCard extends StatelessWidget {
  const SatuCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 4,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(color: SatuColors.white, borderRadius: BorderRadius.circular(radius)),
    child: child,
  );
}

class SatuButton extends StatelessWidget {
  const SatuButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = SatuColors.coral,
    this.textColor = SatuColors.white,
    this.icon,
    this.height = 44,
    this.radius = 8,
    this.border = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final Color color;
  final Color textColor;
  final IconData? icon;
  final double height;
  final double radius;
  final bool border;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    width: double.infinity,
    child: Material(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: border ? Border.all(color: SatuColors.ink, width: 0.7) : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: textColor),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class FormLabel extends StatelessWidget {
  const FormLabel(this.label, {super.key, this.color = SatuColors.ink});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(label, style: TextStyle(fontSize: 16, color: color)),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.label, this.value, {super.key});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 52,
    child: Row(
      children: [
        SizedBox(width: 102, child: Text(label, style: const TextStyle(fontSize: 14))),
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

void showSatuMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
