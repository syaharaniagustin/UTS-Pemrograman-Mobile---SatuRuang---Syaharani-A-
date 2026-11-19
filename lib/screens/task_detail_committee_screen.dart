import 'package:flutter/material.dart';

import 'package:flutterfun/screens/task_flow_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class TaskDetailCommitteeScreen extends StatefulWidget {
  const TaskDetailCommitteeScreen({super.key});

  @override
  State<TaskDetailCommitteeScreen> createState() => _TaskDetailCommitteeScreenState();
}

class _TaskDetailCommitteeScreenState extends State<TaskDetailCommitteeScreen> {
  final _feedback = TextEditingController();

  @override
  void initState() {
    super.initState();
    _feedback.text = TaskFlowDemo.activeTask.coordinatorFeedback;
  }

  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final task = TaskFlowDemo.activeTask;
    return SatuRuangShell(
      selectedTab: SatuTab.tasks,
      showBack: true,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        children: [
          const PageHeading('Tinjau Hasil Tugas', bold: true),
          const SizedBox(height: 1),
          Text('${task.title} · Divisi Publikasi', style: const TextStyle(color: SatuColors.muted)),
          const SizedBox(height: 10),
          _submissionSummary(task),
          const SizedBox(height: 16),
          _filePreview(task),
          const SizedBox(height: 23),
          const FormLabel('Catatan untuk anggota'),
          SizedBox(height: 86, child: TextField(
            controller: _feedback,
            minLines: null,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: const InputDecoration(
              hintText: 'Contoh: Perbesar judul dan rapikan jarak logo.',
              contentPadding: EdgeInsets.all(16),
            ),
          )),
          const SizedBox(height: 22),
          const SectionHeading('Pilih tindakan', color: SatuColors.navy),
          const SizedBox(height: 7),
          SatuButton(label: 'Setujui Tugas', onPressed: () => _approve(task)),
          const SizedBox(height: 12),
          SatuButton(label: 'Minta Revisi', color: SatuColors.cream, textColor: SatuColors.ink,
              onPressed: () => _requestRevision(task)),
          const SizedBox(height: 10),
          const Text('Anggota akan menerima notifikasi beserta catatanmu.',
              style: TextStyle(fontSize: 12, color: SatuColors.muted)),
        ],
      ),
    );
  }

  Widget _submissionSummary(TaskFlowItem task) => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: SizedBox(height: 62, child: Row(children: [
      CircleAvatar(radius: 20, backgroundColor: const Color(0xFFEAF5F2),
          child: Text(_initials(task.assignee), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: SatuColors.navy))),
      const SizedBox(width: 12),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(task.assignee, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        Text(task.resultFile.isEmpty ? 'Belum mengirim hasil' : 'Dikirim hari ini · 09.12',
            style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
      ])),
      Container(width: 80, height: 28, alignment: Alignment.center,
        decoration: BoxDecoration(color: const Color(0xFFFFEACC), borderRadius: BorderRadius.circular(14)),
        child: Text(task.status == 'Menunggu tinjauan' ? 'Menunggu' : task.status,
            maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10, color: SatuColors.ink))),
    ])),
  );

  Widget _filePreview(TaskFlowItem task) => SatuCard(
    child: SizedBox(height: 102, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Container(width: 48, height: 48, alignment: Alignment.center,
          decoration: BoxDecoration(color: const Color(0xFFEAF5F2), borderRadius: BorderRadius.circular(8)),
          child: Icon(task.resultFile.toLowerCase().endsWith('.pdf') ? Icons.picture_as_pdf_outlined : Icons.image_outlined,
              color: SatuColors.navy, size: 25)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(task.resultFile.isEmpty ? 'Belum ada file hasil' : task.resultFile,
              maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          Text(task.fileSize.isEmpty ? 'File pratinjau' : task.fileSize,
              style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
        ])),
      ]),
      const SizedBox(height: 14),
      Text(task.memberNote.isEmpty ? 'Anggota belum menambahkan catatan.' : '“${task.memberNote}”',
          maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
    ])),
  );

  String _initials(String name) => name.split(' ').take(2).map((part) => part[0]).join();

  void _approve(TaskFlowItem task) {
    task
      ..status = 'Selesai'
      ..progress = 1
      ..coordinatorFeedback = _feedback.text.trim();
    showSatuMessage(context, 'Tugas disetujui dan anggota diberi notifikasi.');
    Navigator.pop(context);
  }

  void _requestRevision(TaskFlowItem task) {
    if (_feedback.text.trim().isEmpty) {
      showSatuMessage(context, 'Tambahkan catatan revisi untuk anggota.');
      return;
    }
    task
      ..status = 'Menunggu revisi'
      ..progress = .75
      ..coordinatorFeedback = _feedback.text.trim();
    showSatuMessage(context, 'Catatan revisi dikirim kepada anggota.');
    Navigator.pop(context);
  }
}
