import 'package:flutter/material.dart';

import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class TaskManagementScreen extends StatefulWidget {
  const TaskManagementScreen({super.key});

  @override
  State<TaskManagementScreen> createState() => _TaskManagementScreenState();
}

class _TaskManagementScreenState extends State<TaskManagementScreen> {
  final _title = TextEditingController();
  final _description = TextEditingController();
  String? _assignee;
  DateTime? _deadline;
  final List<_ManagedTask> _tasks = [
    _ManagedTask(title: '1'),
    _ManagedTask(title: '2'),
  ];
  int? _editingIndex;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime(2026, 11, 12),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );
    if (date != null) setState(() => _deadline = date);
  }

  void _createTask() {
    if (_title.text.trim().isEmpty) {
      showSatuMessage(context, 'Isi judul tugas terlebih dahulu.');
      return;
    }
    final task = _ManagedTask(
      title: _title.text.trim(),
      description: _description.text.trim(),
      assignee: _assignee ?? '-',
      deadline: _deadline,
    );
    final wasEditing = _editingIndex != null;
    setState(() {
      if (_editingIndex == null) {
        _tasks.add(task);
      } else {
        _tasks[_editingIndex!] = task;
      }
      _editingIndex = null;
      _assignee = null;
      _deadline = null;
      _title.clear();
      _description.clear();
    });
    showSatuMessage(
      context,
      wasEditing ? 'Perubahan tugas disimpan.' : 'Tugas disimpan.',
    );
  }

  @override
  Widget build(BuildContext context) => SatuRuangShell(
    showBack: true,
    selectedTab: SatuTab.tasks,
    body: standardPage(
      'Manajemen Tugas Panitia',
      [
        const SectionHeading('Buat Tugas Baru'),
        const SizedBox(height: 16),
        const FormLabel('Judul Tugas'),
        TextField(controller: _title, decoration: const InputDecoration(isDense: true)),
        const SizedBox(height: 16),
        const FormLabel('Deskripsi Tugas'),
        TextField(
          controller: _description,
          minLines: 3,
          maxLines: 4,
          decoration: const InputDecoration(isDense: true),
        ),
        const SizedBox(height: 16),
        const FormLabel('Tugaskan Kepada'),
        DropdownButtonFormField<String>(
          initialValue: _assignee,
          isExpanded: true,
          decoration: const InputDecoration(isDense: true),
          hint: const Text('Pilih Anggota Panitia'),
          items: const [
            DropdownMenuItem(value: 'Jeno', child: Text('Jeno')),
            DropdownMenuItem(value: 'Mira', child: Text('Mira')),
            DropdownMenuItem(value: 'Sinta', child: Text('Sinta')),
          ],
          onChanged: (value) => setState(() => _assignee = value),
        ),
        const SizedBox(height: 16),
        const FormLabel('Batas Waktu'),
        OutlinedButton.icon(
          onPressed: _pickDate,
          icon: const Icon(Icons.calendar_month_outlined),
          label: Text(
            _deadline == null
                ? 'Pilih tanggal'
                : MaterialLocalizations.of(context).formatMediumDate(_deadline!),
          ),
          style: OutlinedButton.styleFrom(
            alignment: Alignment.centerLeft,
            foregroundColor: SatuColors.ink,
            backgroundColor: SatuColors.white,
            minimumSize: const Size.fromHeight(44),
            side: const BorderSide(color: SatuColors.line),
          ),
        ),
        const SizedBox(height: 16),
        SatuButton(
          label: _editingIndex == null ? 'Buat Tugas' : 'Simpan Perubahan',
          onPressed: _createTask,
        ),
        const SizedBox(height: 24),
        const SectionHeading('Daftar Tugas'),
        const SizedBox(height: 12),
        ..._tasks.asMap().entries.map((entry) {
          final index = entry.key;
          final task = entry.value;
          final deadline = task.deadline == null
              ? '-'
              : MaterialLocalizations.of(context).formatMediumDate(task.deadline!);
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: SatuCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeading(task.title),
                  const SizedBox(height: 8),
                  Text(
                    'Deskripsi: ${task.description.isEmpty ? '-' : task.description}\n'
                    'Ditugaskan kepada: ${task.assignee}\n'
                    'Batas Waktu: $deadline\n'
                    'Status Tugas: -',
                    style: const TextStyle(color: SatuColors.muted, height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: SatuButton(
                          label: 'Edit',
                          color: SatuColors.teal,
                          textColor: SatuColors.ink,
                          onPressed: () {
                            setState(() {
                              _editingIndex = index;
                              _title.text = task.title;
                              _description.text = task.description;
                              _assignee = task.assignee == '-' ? null : task.assignee;
                              _deadline = task.deadline;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SatuButton(
                          label: 'Hapus',
                          color: SatuColors.cream,
                          textColor: SatuColors.ink,
                          onPressed: () => setState(() {
                            _tasks.removeAt(index);
                            if (_editingIndex == index) _editingIndex = null;
                          }),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    ),
  );
}

class _ManagedTask {
  const _ManagedTask({
    required this.title,
    this.description = '',
    this.assignee = '-',
    this.deadline,
  });

  final String title;
  final String description;
  final String assignee;
  final DateTime? deadline;
}
