import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/task_flow_data.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';

class TaskDetailMemberScreen extends StatefulWidget {
  const TaskDetailMemberScreen({super.key});

  @override
  State<TaskDetailMemberScreen> createState() => _TaskDetailMemberScreenState();
}

class _TaskDetailMemberScreenState extends State<TaskDetailMemberScreen> {
  @override
  Widget build(BuildContext context) {
    final task = TaskFlowDemo.activeTask;
    return SatuRuangShell(
      selectedTab: SatuTab.tasks,
      showBack: true,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        children: [
          const PageHeading('Detail Tugas', bold: true),
          const SizedBox(height: 24),
          SatuCard(child: SizedBox(height: 78, child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeading(task.title, color: SatuColors.navy),
              const SizedBox(height: 12),
              Text(task.description, maxLines: 2, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: SatuColors.muted, height: 1.5)),
            ],
          ))),
          const SizedBox(height: 24),
          _taskInfo(task),
          const SizedBox(height: 24),
          SectionHeading('Aksi', color: SatuColors.navy),
          const SizedBox(height: 12),
          SatuButton(label: 'Upload Hasil Tugas', icon: Icons.upload_file_outlined,
            onPressed: () async {
              await Navigator.pushNamed(context, SatuRoutes.taskUpload);
              if (mounted) setState(() {});
            }),
          const SizedBox(height: 12),
          SatuButton(label: 'Tunda Tugas', color: SatuColors.cream, textColor: SatuColors.ink,
            onPressed: () {
              setState(() => task.deadline = task.deadline.add(const Duration(days: 1)));
              showSatuMessage(context, 'Tenggat tugas ditunda satu hari.');
            }),
        ],
      ),
    );
  }

  Widget _taskInfo(TaskFlowItem task) => SizedBox(height: 174, child: Column(children: [
    _infoRow('Tenggat Waktu', task.fullDeadline),
    const Divider(height: 1, color: SatuColors.line),
    _infoRow('Status', task.status),
    const Divider(height: 1, color: SatuColors.line),
    _infoRow('Ditugaskan Kepada', task.assignee),
  ]));

  Widget _infoRow(String label, String value) => SizedBox(height: 57.3, child: Row(children: [
    Expanded(child: Text(label, style: const TextStyle(fontSize: 14, color: SatuColors.muted))),
    Text(value, textAlign: TextAlign.right, style: const TextStyle(fontSize: 14, color: SatuColors.ink)),
  ]));
}
