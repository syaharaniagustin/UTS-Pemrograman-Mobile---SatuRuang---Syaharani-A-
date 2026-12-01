import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saturuang/auth/auth_controller.dart';
import 'package:saturuang/auth/models.dart';
import 'package:saturuang/navigation/app_routes.dart';
import 'package:saturuang/screens/login_screen.dart';
import 'package:saturuang/screens/profile_screen.dart';
import 'package:saturuang/screens/registration_screen.dart';
import 'package:saturuang/screens/splash_screen.dart';

void main() {
  testWidgets('Masuk opens Google login instead of restoring dashboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 917);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final auth = _RestoredSessionAuthController();
    addTearDown(auth.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(auth: auth),
        routes: {
          SatuRoutes.login: (_) => LoginScreen(auth: auth),
          SatuRoutes.registration: (_) => RegistrationScreen(auth: auth),
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Masuk'), findsOneWidget);
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.text('Lanjutkan dengan Google'), findsOneWidget);
  });

  testWidgets('Google login opens the incomplete profile form', (tester) async {
    final auth = _GoogleSetupAuthController();
    addTearDown(auth.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(auth: auth),
        routes: {
          SatuRoutes.registration: (_) => RegistrationScreen(auth: auth),
        },
      ),
    );

    await tester.tap(find.text('Lanjutkan dengan Google'));
    await tester.pumpAndSettle();

    expect(find.text('Nama Lengkap'), findsOneWidget);
    expect(find.text('Nomor HP'), findsOneWidget);
  });

  testWidgets('Google login with a complete profile opens dashboard', (
    tester,
  ) async {
    final auth = _GoogleSetupAuthController(profileCompleted: true);
    addTearDown(auth.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(auth: auth),
        routes: {
          SatuRoutes.registration: (_) => RegistrationScreen(auth: auth),
          SatuRoutes.dashboard: (_) =>
              const Scaffold(body: Text('Dashboard SatuRuang')),
        },
      ),
    );

    await tester.tap(find.text('Lanjutkan dengan Google'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard SatuRuang'), findsOneWidget);
    expect(find.text('Lengkapi Profil'), findsNothing);
  });

  testWidgets('new Google user completes profile before dashboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final auth = _SetupRequiredAuthController();
    addTearDown(auth.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: RegistrationScreen(auth: auth),
        routes: {
          SatuRoutes.dashboard: (_) =>
              const Scaffold(body: Text('Dashboard SatuRuang')),
        },
      ),
    );

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(2));
    expect(tester.widget<TextFormField>(fields.first).enabled, isTrue);

    await tester.enterText(fields.at(0), 'Nadia Putri');
    await tester.enterText(fields.at(1), '081234567890');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan Profil'));
    await tester.pumpAndSettle();

    expect(auth.savedFullName, 'Nadia Putri');
    expect(auth.savedPhoneNumber, '081234567890');
    expect(find.text('Dashboard SatuRuang'), findsOneWidget);
  });

  testWidgets('logging out from profile returns to login', (tester) async {
    final auth = _LogoutAuthController();
    addTearDown(auth.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: ProfileScreen(auth: auth),
        routes: {
          SatuRoutes.login: (_) => const Scaffold(body: Text('Halaman login')),
        },
      ),
    );

    await tester.scrollUntilVisible(
      find.text('Keluar Akun'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Keluar Akun'));
    await tester.pumpAndSettle();

    expect(find.text('Halaman login'), findsOneWidget);
  });
}

class _SetupRequiredAuthController extends AuthController {
  _SetupRequiredAuthController() {
    status = AuthStatus.profileIncomplete;
    user = const AppUser(
      id: 'auth-user',
      name: 'Nadia',
      email: 'nadia@example.com',
      emailVerified: true,
    );
    profile = SatuRuangProfile(
      id: 'domain-profile',
      fullName: 'Nadia',
      email: 'nadia@example.com',
      profileCompleted: false,
    );
  }

  String? savedFullName;
  String? savedPhoneNumber;

  @override
  Future<void> completeProfile({
    required String fullName,
    required String phoneNumber,
  }) async {
    savedFullName = fullName;
    savedPhoneNumber = phoneNumber;
    profile = SatuRuangProfile(
      id: profile!.id,
      fullName: fullName,
      phoneNumber: phoneNumber,
      profileCompleted: true,
    );
    status = AuthStatus.signedIn;
    notifyListeners();
  }
}

class _GoogleSetupAuthController extends AuthController {
  _GoogleSetupAuthController({this.profileCompleted = false}) {
    status = AuthStatus.signedOut;
  }

  final bool profileCompleted;

  @override
  Future<void> signInWithGoogle() async {
    status = profileCompleted
        ? AuthStatus.signedIn
        : AuthStatus.profileIncomplete;
    user = const AppUser(
      id: 'auth-user',
      email: 'nadia@example.com',
      emailVerified: true,
    );
    profile = SatuRuangProfile(
      id: 'domain-profile',
      fullName: 'Nadia',
      email: 'nadia@example.com',
      profileCompleted: profileCompleted,
    );
    notifyListeners();
  }
}

class _LogoutAuthController extends AuthController {
  _LogoutAuthController() {
    status = AuthStatus.signedIn;
  }

  @override
  Future<void> logout() async {
    status = AuthStatus.signedOut;
    notifyListeners();
  }
}

class _RestoredSessionAuthController extends AuthController {
  _RestoredSessionAuthController() {
    status = AuthStatus.signedIn;
  }

  @override
  Future<void> logout() async {
    status = AuthStatus.signedOut;
    notifyListeners();
  }
}
