import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/task_flow_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class CoordinatorTaskManagementScreen extends StatefulWidget {
  const CoordinatorTaskManagementScreen({super.key});

  @override
  State<CoordinatorTaskManagementScreen> createState() => _CoordinatorTaskManagementScreenState();
}

class _CoordinatorTaskManagementScreenState extends State<CoordinatorTaskManagementScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  String? _assignee;
  DateTime? _deadline;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime(2026, 11, 20),
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (date != null) setState(() => _deadline = date);
  }

  void _createTask() {
    if (_title.text.trim().isEmpty || _description.text.trim().isEmpty || _assignee == null || _deadline == null) {
      showSatuMessage(context, 'Lengkapi judul, deskripsi, anggota, dan tenggat tugas.');
      return;
    }
    TaskFlowDemo.tasks.insert(0, TaskFlowItem(
      title: _title.text.trim(),
      description: _description.text.trim(),
      assignee: _assignee!,
      deadline: _deadline!,
      isDemoTask: false,
    ));
    setState(() {
      _title.clear();
      _description.clear();
      _assignee = null;
      _deadline = null;
    });
    showSatuMessage(context, 'Tugas baru berhasil dibuat.');
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    selectedTab: SatuTab.tasks,
    showBack: true,
    body: ListView(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
      children: [
        const PageHeading('Manajemen Tugas', bold: true),
        const SizedBox(height: 3),
        const Text('Buat tugas dan pantau pembagian kerja divisi.', style: TextStyle(color: SatuColors.muted)),
        const SizedBox(height: 10),
        _taskForm(),
        const SizedBox(height: 18),
        Row(children: [
          const Expanded(child: SectionHeading('Tugas terbaru', color: SatuColors.navy)),
          TextButton(onPressed: () => Navigator.pushNamed(context, SatuRoutes.taskKanban),
            child: const Text('Lihat semua', style: TextStyle(fontSize: 12, color: SatuColors.navy))),
        ]),
        const SizedBox(height: 4),
        for (final task in TaskFlowDemo.recentCoordinatorTasks) ...[
          _recentTask(context, task),
          const SizedBox(height: 12),
        ],
      ],
    ),
  );

  Widget _taskForm() => SatuCard(
    padding: const EdgeInsets.all(16),
    child: SizedBox(
      height: 336,
      child: Stack(children: [
        const Positioned(left: 0, top: 0, child: Text('Buat Tugas Baru', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: SatuColors.navy))),
        const Positioned(left: 0, top: 30, child: Text('Judul tugas', style: TextStyle(fontSize: 13, color: SatuColors.ink))),
        Positioned(left: 0, top: 50, width: 332, height: 36, child: TextField(controller: _title,
          decoration: const InputDecoration(isDense: true, hintText: 'Contoh: Desain poster utama', contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)))),
        const Positioned(left: 0, top: 97, child: Text('Deskripsi', style: TextStyle(fontSize: 13, color: SatuColors.ink))),
        Positioned(left: 0, top: 117, width: 332, height: 48, child: TextField(controller: _description, minLines: null, maxLines: null, expands: true,
          decoration: const InputDecoration(isDense: true, hintText: 'Jelaskan hasil yang diharapkan...', contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10)))),
        const Positioned(left: 0, top: 177, child: Text('Tugaskan kepada', style: TextStyle(fontSize: 13, color: SatuColors.ink))),
        Positioned(left: 0, top: 197, width: 332, height: 36, child: DropdownButtonFormField<String>(
          initialValue: _assignee, isDense: true, decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 7)),
          hint: const Text('Pilih anggota divisi', style: TextStyle(fontSize: 13)),
          items: const ['Nadia Putri', 'Karina Putri', 'Raka Aditya', 'Jeno Pratama'].map((name) => DropdownMenuItem(value: name, child: Text(name))).toList(),
          onChanged: (value) => setState(() => _assignee = value),
        )),
        const Positioned(left: 0, top: 245, child: Text('Tenggat waktu', style: TextStyle(fontSize: 13, color: SatuColors.ink))),
        Positioned(left: 0, top: 265, width: 332, height: 36, child: OutlinedButton(
          onPressed: _pickDate,
          style: OutlinedButton.styleFrom(alignment: Alignment.centerLeft, foregroundColor: SatuColors.muted,
            padding: const EdgeInsets.symmetric(horizontal: 12), side: const BorderSide(color: SatuColors.line),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
          child: Row(children: [
            Expanded(child: Text(_deadline == null ? 'Pilih tanggal tenggat' : MaterialLocalizations.of(context).formatMediumDate(_deadline!), style: const TextStyle(fontSize: 13))),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ]),
        )),
        Positioned(left: 0, top: 308, width: 332, height: 36, child: SatuButton(label: 'Buat Tugas', height: 36, radius: 6, onPressed: _createTask)),
      ]),
    ),
  );

  Widget _recentTask(BuildContext context, TaskFlowItem task) => InkWell(
    borderRadius: BorderRadius.circular(8),
    onTap: () async {
      TaskFlowDemo.activeTask = task;
      await Navigator.pushNamed(context, SatuRoutes.taskDetailCommittee);
      if (mounted) setState(() {});
    },
    child: SatuCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: SizedBox(height: 48, child: Row(children: [
        Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(task.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text('${task.assignee} · Tenggat ${task.shortDeadline}', style: const TextStyle(fontSize: 11, color: SatuColors.muted)),
        ])),
        Container(width: 108, alignment: Alignment.center, padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(color: const Color(0xFFEAF5F2), borderRadius: BorderRadius.circular(12)),
          child: Text(task.status, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: SatuColors.navy))),
      ])),
    ),
  );
}
