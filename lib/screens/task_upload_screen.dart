import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/task_flow_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class TaskUploadScreen extends StatefulWidget {
  const TaskUploadScreen({super.key});

  @override
  State<TaskUploadScreen> createState() => _TaskUploadScreenState();
}

class _TaskUploadScreenState extends State<TaskUploadScreen> {
  final _note = TextEditingController();
  String _fileName = 'rundown_festival_v1.pdf';
  String _fileSize = '2,4 MB';

  @override
  void initState() {
    super.initState();
    final task = TaskFlowDemo.activeTask;
    if (task.resultFile.isNotEmpty) {
      _fileName = task.resultFile;
      _fileSize = task.fileSize.replaceAll(RegExp(r'^[A-Z]+ · '), '');
      _note.text = task.memberNote;
    }
  }

  @override
  void dispose() {
    _note.dispose();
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
          const PageHeading('Kirim Hasil Tugas', bold: true),
          const SizedBox(height: 1),
          const Text('Pastikan file dan catatanmu sudah siap.', style: TextStyle(color: SatuColors.muted)),
          const SizedBox(height: 10),
          _taskSummary(task),
          const SizedBox(height: 24),
          const SectionHeading('Lampiran tugas', color: SatuColors.navy),
          const SizedBox(height: 6),
          _uploadArea(),
          const SizedBox(height: 16),
          _selectedFile(),
          const SizedBox(height: 22),
          const FormLabel('Catatan untuk koordinator'),
          SizedBox(height: 74, child: TextField(
            controller: _note,
            minLines: null,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            decoration: const InputDecoration(
              hintText: 'Tambahkan catatan atau konteks hasil tugas...',
              contentPadding: EdgeInsets.all(16),
            ),
          )),
          const SizedBox(height: 20),
          SatuButton(label: 'Kirim untuk Ditinjau', onPressed: _submitForReview),
          const SizedBox(height: 10),
          TextButton(
            onPressed: _saveDraft,
            style: TextButton.styleFrom(foregroundColor: SatuColors.navy, minimumSize: const Size.fromHeight(34)),
            child: const Text('Simpan sebagai draf'),
          ),
        ],
      ),
    );
  }

  Widget _taskSummary(TaskFlowItem task) => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: SizedBox(height: 80, child: Row(children: [
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(task.title, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600, color: SatuColors.navy)),
        const SizedBox(height: 5),
        Text('Tenggat ${task.fullDeadline}', style: const TextStyle(fontSize: 12, color: SatuColors.muted)),
      ])),
      Container(height: 28, padding: const EdgeInsets.symmetric(horizontal: 10), alignment: Alignment.center,
        decoration: BoxDecoration(color: const Color(0xFFEAF5F2), borderRadius: BorderRadius.circular(14)),
        child: Text(task.status, style: const TextStyle(fontSize: 11, color: SatuColors.navy))),
    ])),
  );

  Widget _uploadArea() => InkWell(
    onTap: _chooseFile,
    borderRadius: BorderRadius.circular(8),
    child: Container(
      height: 150,
      decoration: BoxDecoration(
        color: const Color(0xFFF5FAF8),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: SatuColors.teal, width: 1.2),
      ),
      child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.cloud_upload_outlined, size: 32, color: SatuColors.teal),
        SizedBox(height: 12),
        Text('Pilih file untuk diunggah', style: TextStyle(fontSize: 14, color: SatuColors.navy, fontWeight: FontWeight.w600)),
        SizedBox(height: 8),
        Text('PDF, JPG, PNG · Maksimal 20 MB', style: TextStyle(fontSize: 12, color: SatuColors.muted)),
      ]),
    ),
  );

  Widget _selectedFile() => SatuCard(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: SizedBox(height: 44, child: Row(children: [
      Container(width: 36, height: 36, alignment: Alignment.center,
        decoration: BoxDecoration(color: const Color(0xFFEAF5F2), borderRadius: BorderRadius.circular(6)),
        child: Text(_fileName.split('.').last.toUpperCase(), style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: SatuColors.navy))),
      const SizedBox(width: 12),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(_fileName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        Text('$_fileSize · siap dikirim', style: const TextStyle(fontSize: 11, color: SatuColors.muted)),
      ])),
      IconButton(onPressed: () => setState(() => _fileName = ''),
          tooltip: 'Hapus file', icon: const Icon(Icons.close, size: 18, color: SatuColors.muted)),
    ])),
  );

  Future<void> _chooseFile() async {
    final selected = await showModalBottomSheet<(String, String)>(
      context: context,
      builder: (context) => SafeArea(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const ListTile(title: Text('Pilih file contoh'), subtitle: Text('PDF, JPG, atau PNG · maksimal 20 MB')),
        for (final file in const [
          ('rundown_festival_v1.pdf', '2,4 MB'),
          ('rundown_festival_final.pdf', '4,8 MB'),
          ('jadwal_acara.png', '1,7 MB'),
        ])
          ListTile(leading: const Icon(Icons.insert_drive_file_outlined), title: Text(file.$1), subtitle: Text(file.$2),
            onTap: () => Navigator.pop(context, file)),
        const SizedBox(height: 12),
      ])),
    );
    if (selected != null && mounted) {
      setState(() { _fileName = selected.$1; _fileSize = selected.$2; });
    }
  }

  void _submitForReview() {
    if (_fileName.isEmpty) {
      showSatuMessage(context, 'Pilih file hasil tugas terlebih dahulu.');
      return;
    }
    final task = TaskFlowDemo.activeTask;
    task
      ..resultFile = _fileName
      ..fileSize = '${_fileName.split('.').last.toUpperCase()} · $_fileSize'
      ..memberNote = _note.text.trim()
      ..status = 'Menunggu tinjauan'
      ..progress = .85;
    Navigator.pushReplacementNamed(context, SatuRoutes.taskDetailCommittee);
  }

  void _saveDraft() {
    final task = TaskFlowDemo.activeTask;
    task
      ..resultFile = _fileName
      ..fileSize = _fileName.isEmpty ? '' : '${_fileName.split('.').last.toUpperCase()} · $_fileSize'
      ..memberNote = _note.text.trim()
      ..status = 'Draf';
    Navigator.pop(context);
  }
}
