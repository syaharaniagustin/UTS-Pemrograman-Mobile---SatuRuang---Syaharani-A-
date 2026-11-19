import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';
import 'package:flutterfun/widgets/screen_widgets.dart';
import 'package:flutterfun/screens/task_flow_data.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  @override
  Widget build(BuildContext context) {
    final tasks = TaskFlowDemo.memberTasks;
    return SatuRuangShell(
      selectedTab: SatuTab.tasks,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
        children: [
          const PageHeading('Tugas Panitia', bold: true),
          const SizedBox(height: 24),
          const SectionHeading('Daftar Tugas', color: SatuColors.navy),
          const SizedBox(height: 16),
          for (var i = 0; i < tasks.length; i++) ...[
            _taskCard(context, tasks[i], i),
            if (i < tasks.length - 1) const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _taskCard(BuildContext context, TaskFlowItem task, int index) {
    final cardHeight = index == 0 ? 208.0 : 187.0;
    final descriptionHeight = index == 0 ? 84.0 : 63.0;
    return SatuCard(
      child: SizedBox(
        height: cardHeight - 32,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: 24, child: SectionHeading(task.title, color: SatuColors.navy)),
          const SizedBox(height: 12),
          SizedBox(height: descriptionHeight, child: Text(
            '${task.description}\nDitugaskan: ${task.assignee}\nTenggat: ${task.shortDeadline} 2026 · ${task.status}',
            style: const TextStyle(color: SatuColors.muted, height: 1.5),
          )),
          const Spacer(),
          SizedBox(height: 44, child: SatuButton(
            label: 'Detail Tugas', color: SatuColors.cream, textColor: SatuColors.ink,
            onPressed: () async {
              TaskFlowDemo.activeTask = task;
              await Navigator.pushNamed(context, SatuRoutes.taskDetailMember);
              if (mounted) setState(() {});
            },
          )),
        ]),
      ),
    );
  }
}
