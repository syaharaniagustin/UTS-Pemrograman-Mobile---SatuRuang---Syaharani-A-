import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/saturuang_app.dart';

void main() {
  testWidgets('login offers Google sign-in and disables unavailable credentials', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SatuRuangApp());
    expect(find.text('SatuRuang'), findsWidgets);
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Masuk ke SatuRuang'), findsOneWidget);
    expect(
      find.text(
        'Login email/password belum terhubung. Gunakan Google untuk masuk.',
      ),
      findsOneWidget,
    );
    expect(
      tester.widget<TextFormField>(find.byType(TextFormField).first).enabled,
      isFalse,
    );
  });

  testWidgets('login can open the registration page', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SatuRuangApp());
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Daftar Sekarang'));
    await tester.pumpAndSettle();
    expect(find.text('Lengkapi Profil'), findsOneWidget);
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
