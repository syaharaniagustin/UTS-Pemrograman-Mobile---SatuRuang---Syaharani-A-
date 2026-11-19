import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/task_flow_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class TaskKanbanScreen extends StatefulWidget {
  const TaskKanbanScreen({super.key});

  @override
  State<TaskKanbanScreen> createState() => _TaskKanbanScreenState();
}

class _TaskKanbanScreenState extends State<TaskKanbanScreen> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final all = TaskFlowDemo.kanbanTasks;
    final tasks = all.where((task) => switch (_filter) {
      'Berjalan' => task.status == 'Dikerjakan',
      'Revisi' => task.status == 'Menunggu revisi' || task.status == 'Menunggu tinjauan',
      'Selesai' => task.status == 'Selesai',
      _ => true,
    }).toList();

    return SatuRuangShell(
      selectedTab: SatuTab.tasks,
      showBack: true,
      body: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'createTaskFromKanban',
          backgroundColor: const Color(0xFFF26457),
          foregroundColor: SatuColors.white,
          icon: const Icon(Icons.add),
          label: const Text('Buat Tugas'),
          onPressed: () async {
            await Navigator.pushNamed(context, SatuRoutes.taskManagement);
            if (mounted) setState(() {});
          },
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 96),
          children: [
            const PageHeading('Tugas Divisi', bold: true),
            const SizedBox(height: 1),
            const Text('Publikasi · Festival Kampus 2026', style: TextStyle(color: SatuColors.muted)),
            const SizedBox(height: 9),
            SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: [
              for (final label in const ['Semua', 'Berjalan', 'Revisi', 'Selesai']) ...[
                _filterChip(label),
                const SizedBox(width: 8),
              ],
            ])),
            const SizedBox(height: 14),
            const Text('12 tugas · 7 selesai · 3 berjalan · 2 baru', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
            const SizedBox(height: 10),
            for (final task in tasks) ...[
              _taskCard(context, task),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String label) {
    final selected = _filter == label;
    return InkWell(
      onTap: () => setState(() => _filter = label),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? SatuColors.navy : SatuColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? SatuColors.navy : SatuColors.line),
        ),
        child: Text(label, style: TextStyle(fontSize: 12, color: selected ? SatuColors.white : SatuColors.ink)),
      ),
    );
  }

  Widget _taskCard(BuildContext context, TaskFlowItem task) => InkWell(
    onTap: () async {
      TaskFlowDemo.activeTask = task;
      await Navigator.pushNamed(context, SatuRoutes.taskDetailCommittee);
      if (mounted) setState(() {});
    },
    borderRadius: BorderRadius.circular(8),
    child: SatuCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SizedBox(height: 92, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(task.title, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: SatuColors.navy))),
          _statusBadge(task.status),
        ]),
        const SizedBox(height: 4),
        Text('${task.assignee} · ${task.shortDeadline}', style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
        const Spacer(),
        ClipRRect(borderRadius: BorderRadius.circular(8), child: SizedBox(height: 8, child: Row(children: [
          Expanded(flex: (task.progress * 100).round().clamp(1, 100).toInt(), child: Container(color: SatuColors.teal)),
          if (task.progress < 1) Expanded(flex: 100 - (task.progress * 100).round().clamp(1, 100).toInt(), child: Container(color: const Color(0xFFE8F0ED))),
        ]))),
        const SizedBox(height: 3),
        Text(task.status == 'Menunggu revisi' ? 'Unggah revisi untuk ditinjau' : _statusDescription(task.status),
            style: const TextStyle(fontSize: 11, color: SatuColors.muted)),
      ])),
    ),
  );

  Widget _statusBadge(String status) => Container(
    constraints: const BoxConstraints(minWidth: 72, maxWidth: 112),
    height: 28,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    alignment: Alignment.center,
    decoration: BoxDecoration(color: _statusColor(status).withValues(alpha: .14), borderRadius: BorderRadius.circular(14)),
    child: Text(status, maxLines: 1, overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 10, color: SatuColors.ink)),
  );

  String _statusDescription(String status) => switch (status) {
    'Dikerjakan' => 'Sedang dikerjakan',
    'Selesai' => 'Selesai',
    'Menunggu tinjauan' => 'Hasil tugas menunggu tinjauan',
    'Draf' => 'Draf belum dikirim',
    _ => 'Belum dimulai',
  };

  Color _statusColor(String status) => switch (status) {
    'Selesai' => SatuColors.teal,
    'Dikerjakan' => const Color(0xFFFABA4A),
    'Belum dimulai' => SatuColors.cream,
    _ => SatuColors.coral,
  };
}
