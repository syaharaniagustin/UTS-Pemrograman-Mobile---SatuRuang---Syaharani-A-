import 'package:flutter/material.dart';

import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/screens/event_calendar_screen.dart';
import 'package:flutterfun/screens/add_schedule_screen.dart';
import 'package:flutterfun/screens/committee_dashboard_screen.dart';
import 'package:flutterfun/screens/dashboard_activity_screen.dart';
import 'package:flutterfun/screens/dashboard_screen.dart';
import 'package:flutterfun/screens/coordinator_dashboard_screen.dart';
import 'package:flutterfun/screens/event_management_screen.dart';
import 'package:flutterfun/screens/login_screen.dart';
import 'package:flutterfun/screens/member_management_screen.dart';
import 'package:flutterfun/screens/invite_member_screen.dart';
import 'package:flutterfun/screens/committee_statistics_screen.dart';
import 'package:flutterfun/screens/profile_screen.dart';
import 'package:flutterfun/screens/registration_screen.dart';
import 'package:flutterfun/screens/splash_screen.dart';
import 'package:flutterfun/screens/notifications_screen.dart';
import 'package:flutterfun/screens/invitations_screen.dart';
import 'package:flutterfun/screens/room_chat_screen.dart';
import 'package:flutterfun/screens/task_detail_committee_screen.dart';
import 'package:flutterfun/screens/task_detail_member_screen.dart';
import 'package:flutterfun/screens/coordinator_task_management_screen.dart';
import 'package:flutterfun/screens/task_kanban_screen.dart';
import 'package:flutterfun/screens/task_upload_screen.dart';
import 'package:flutterfun/screens/tasks_screen.dart';
import 'package:flutterfun/theme/saturuang_theme.dart';

class SatuRuangApp extends StatelessWidget {
  const SatuRuangApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SatuRuang',
    debugShowCheckedModeBanner: false,
    theme: SatuRuangTheme.light,
    initialRoute: SatuRoutes.splash,
    routes: {
      SatuRoutes.splash: (_) => const SplashScreen(),
      SatuRoutes.login: (_) => const LoginScreen(),
      SatuRoutes.registration: (_) => const RegistrationScreen(),
      SatuRoutes.notifications: (_) => const NotificationsScreen(),
      SatuRoutes.invitations: (_) => const InvitationsScreen(),
      SatuRoutes.dashboard: (_) => const DashboardActivityScreen(),
      SatuRoutes.dashboardSummary: (_) => const DashboardScreen(),
      SatuRoutes.dashboardCoordinator: (_) => const CoordinatorDashboardScreen(),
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
      SatuRoutes.profile: (_) => const ProfileScreen(),
    },
  );
}
