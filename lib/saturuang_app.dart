import 'package:flutter/material.dart';

import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/screens/event_calendar_screen.dart';
import 'package:saturuang/screens/add_schedule_screen.dart';
import 'package:saturuang/screens/committee_dashboard_screen.dart';
import 'package:saturuang/screens/dashboard_activity_screen.dart';
import 'package:saturuang/screens/dashboard_screen.dart';
import 'package:saturuang/screens/coordinator_dashboard_screen.dart';
import 'package:saturuang/screens/event_management_screen.dart';
import 'package:saturuang/screens/login_screen.dart';
import 'package:saturuang/screens/member_management_screen.dart';
import 'package:saturuang/screens/invite_member_screen.dart';
import 'package:saturuang/screens/committee_statistics_screen.dart';
import 'package:saturuang/screens/profile_screen.dart';
import 'package:saturuang/screens/registration_screen.dart';
import 'package:saturuang/screens/splash_screen.dart';
import 'package:saturuang/screens/notifications_screen.dart';
import 'package:saturuang/screens/invitations_screen.dart';
import 'package:saturuang/screens/room_chat_screen.dart';
import 'package:saturuang/screens/task_detail_committee_screen.dart';
import 'package:saturuang/screens/task_detail_member_screen.dart';
import 'package:saturuang/screens/coordinator_task_management_screen.dart';
import 'package:saturuang/screens/task_kanban_screen.dart';
import 'package:saturuang/screens/task_upload_screen.dart';
import 'package:saturuang/screens/tasks_screen.dart';
import 'package:saturuang/theme/saturuang_theme.dart';

class SatuRuangApp extends StatefulWidget {
  const SatuRuangApp({super.key});

  @override
  State<SatuRuangApp> createState() => _SatuRuangAppState();
}

class _SatuRuangAppState extends State<SatuRuangApp> {
  final _auth = AuthController();

  @override
  void dispose() {
    _auth.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SatuRuang',
    debugShowCheckedModeBanner: false,
    theme: SatuRuangTheme.light,
    initialRoute: SatuRoutes.splash,
    routes: {
      SatuRoutes.splash: (_) => SplashScreen(auth: _auth),
      SatuRoutes.login: (_) => LoginScreen(auth: _auth),
      SatuRoutes.registration: (_) => RegistrationScreen(auth: _auth),
      SatuRoutes.notifications: (_) => const NotificationsScreen(),
      SatuRoutes.invitations: (_) => const InvitationsScreen(),
      SatuRoutes.dashboard: (_) => const DashboardActivityScreen(),
      SatuRoutes.dashboardSummary: (_) => const DashboardScreen(),
      SatuRoutes.dashboardCoordinator: (_) =>
          const CoordinatorDashboardScreen(),
      SatuRoutes.committeeDashboard: (_) => const CommitteeDashboardScreen(),
      SatuRoutes.tasks: (_) => const TasksScreen(),
      SatuRoutes.taskDetailMember: (_) => const TaskDetailMemberScreen(),
      SatuRoutes.taskDetailCommittee: (_) => const TaskDetailCommitteeScreen(),
      SatuRoutes.taskManagement: (_) => const CoordinatorTaskManagementScreen(),
      SatuRoutes.taskKanban: (_) => const TaskKanbanScreen(),
      SatuRoutes.taskUpload: (_) => const TaskUploadScreen(),
      SatuRoutes.eventManagement: (_) => const EventManagementScreen(),
      SatuRoutes.calendar: (_) => const EventCalendarScreen(),
      SatuRoutes.addSchedule: (_) => const AddScheduleScreen(),
      SatuRoutes.memberManagement: (_) => const MemberManagementScreen(),
      SatuRoutes.inviteMember: (_) => const InviteMemberScreen(),
      SatuRoutes.committeeStatistics: (_) => const CommitteeStatisticsScreen(),
      SatuRoutes.chat: (_) => const RoomChatScreen(),
      SatuRoutes.profile: (_) => ProfileScreen(auth: _auth),
    },
  );
}
