import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterfun/navigation/app_routes.dart';
import 'package:flutterfun/saturuang_app.dart';

void main() {
  testWidgets('login can open the dashboard and navigate to tasks', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SatuRuangApp());
    expect(find.text('Masuk ke SatuRuang'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'anggota@example.id',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Aktivitas Cepat'), findsOneWidget);

    await tester.tap(find.text('Tugas').last);
    await tester.pumpAndSettle();
    expect(find.text('Daftar Tugas'), findsOneWidget);
  });

  testWidgets('menu exposes the committee and management pages', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SatuRuangApp());
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@example.id',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu SatuRuang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dashboard Panitia'));
    await tester.pumpAndSettle();
    expect(find.text('Tugas Panitia'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu SatuRuang'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kelola Tugas'));
    await tester.pumpAndSettle();
    expect(find.text('Buat Tugas Baru'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Persiapan panggung');
    await tester.tap(find.text('Buat Tugas'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -900));
    await tester.pumpAndSettle();
    expect(find.text('Persiapan panggung'), findsOneWidget);
  });

  testWidgets('all fourteen screen routes build on a phone viewport', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SatuRuangApp());
    const routes = [
      SatuRoutes.login,
      SatuRoutes.registration,
      SatuRoutes.dashboard,
      SatuRoutes.dashboardSummary,
      SatuRoutes.committeeDashboard,
      SatuRoutes.tasks,
      SatuRoutes.taskDetailMember,
      SatuRoutes.taskDetailCommittee,
      SatuRoutes.taskManagement,
      SatuRoutes.eventManagement,
      SatuRoutes.calendar,
      SatuRoutes.memberManagement,
      SatuRoutes.chat,
      SatuRoutes.profile,
    ];
    for (final route in routes) {
      unawaited(
        tester.state<NavigatorState>(find.byType(Navigator)).pushNamed(route),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Route $route');
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
    }
  });
}
