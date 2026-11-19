import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';

class DashboardRoleSwitcher extends StatelessWidget {
  const DashboardRoleSwitcher({super.key, required this.currentRoute});

  final String currentRoute;

  static const _roles = <(String, String, String)>[
    ('Pengguna Biasa', SatuRoutes.dashboardSummary, 'Pengguna Biasa'),
    ('Anggota', SatuRoutes.dashboard, 'Anggota Divisi'),
    ('Koordinator', SatuRoutes.dashboardCoordinator, 'Koordinator Divisi'),
    ('Ketua Pelaksana', SatuRoutes.committeeDashboard, 'Ketua Pelaksana'),
  ];

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
    tooltip: 'Ganti peran demo',
    onSelected: (route) {
      if (route != currentRoute) Navigator.pushReplacementNamed(context, route);
    },
    itemBuilder: (context) => _roles
        .map((role) => PopupMenuItem<String>(
              value: role.$2,
              child: Row(
                children: [
                  if (role.$2 == currentRoute)
                    const Icon(Icons.check, size: 16, color: SatuColors.teal)
                  else
                    const SizedBox(width: 16),
                  const SizedBox(width: 8),
                  Text(role.$1),
                ],
              ),
            ))
        .toList(),
    child: Container(
      height: 34,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: SatuColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.swap_horiz, size: 17, color: SatuColors.navy),
          SizedBox(width: 3),
          Text('Peran', style: TextStyle(fontSize: 11, color: SatuColors.navy)),
        ],
      ),
    ),
  );
}
