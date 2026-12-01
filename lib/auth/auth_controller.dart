import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../config.dart';
import 'api_client.dart';
import 'models.dart';
import 'token_store.dart';

enum AuthStatus {
  restoring,
  signedOut,
  profileIncomplete,
  signedIn,
  restoreFailed,
}

class AuthController extends ChangeNotifier {
  AuthController({TokenStore? tokenStore})
    : tokens = tokenStore ?? TokenStore() {
    api = ApiClient(tokenStore: tokens);
  }

  final TokenStore tokens;
  late final ApiClient api;

  AuthStatus status = AuthStatus.signedOut;
  AppUser? user;
  SatuRuangProfile? profile;
  bool busy = false;
  String? message;

  Future<void>? _googleInitialization;
  Future<void>? _restoreFuture;
  StreamSubscription<GoogleSignInAuthenticationEvent>? _googleEvents;

  Future<void> prepareGoogle() => _googleInitialization ??= _initializeGoogle();

  Future<void> _initializeGoogle() async {
    final google = GoogleSignIn.instance;
    if (kIsWeb) {
      await google.initialize(clientId: googleWebClientId);
      _googleEvents = google.authenticationEvents.listen(
        (event) {
          if (event is GoogleSignInAuthenticationEventSignIn) {
            unawaited(_loginWithIdToken(event.user.authentication.idToken));
          }
        },
        onError: (Object error) {
          debugPrint('Google web sign-in error: $error');
          if (error is GoogleSignInException &&
              error.code == GoogleSignInExceptionCode.canceled) {
            return;
          }
          message = 'Login Google gagal: $error';
          notifyListeners();
        },
      );
    } else {
      await google.initialize(serverClientId: googleWebClientId);
    }
  }

  @override
  void dispose() {
    unawaited(_googleEvents?.cancel());
    super.dispose();
  }

  void _setStatus(
    AuthStatus newStatus, {
    AppUser? signedInUser,
    String? error,
  }) {
    status = newStatus;
    user = signedInUser;
    message = error;
    notifyListeners();
  }

  Future<void> restore() => _restoreFuture ??= _restore();

  Future<void> waitForRestore() async {
    await _restoreFuture;
  }

  Future<void> _restore() async {
    _setStatus(AuthStatus.restoring);
    try {
      if (await tokens.refreshToken() == null) {
        _setStatus(AuthStatus.signedOut);
        return;
      }
      await api.refreshOnce();
      final restoredUser = await api.me();
      await _loadSatuRuangProfile(restoredUser);
    } on ApiException catch (error) {
      await _handleSessionError(error);
    } catch (error, stackTrace) {
      debugPrint('Session restore error: $error\n$stackTrace');
      _setStatus(
        AuthStatus.restoreFailed,
        error: 'Sesi gagal dipulihkan. Periksa koneksi lalu coba lagi.',
      );
    }
  }

  Future<void> _handleSessionError(ApiException error) async {
    if (error.isTransient) {
      _setStatus(AuthStatus.restoreFailed, error: _errorText(error));
    } else {
      if (error.code == 'ACCOUNT_DISABLED') {
        await tokens.clear();
        _setStatus(
          AuthStatus.signedOut,
          error: 'Akun ini tidak dapat digunakan.',
        );
      } else {
        await tokens.clear();
        _setStatus(
          AuthStatus.signedOut,
          error: 'Sesi berakhir. Silakan login kembali.',
        );
      }
    }
  }

  Future<void> signInWithGoogle() async {
    if (busy) return;
    busy = true;
    message = null;
    notifyListeners();
    try {
      await prepareGoogle();
      final account = await GoogleSignIn.instance.authenticate();
      await _exchange(account.authentication.idToken);
    } on GoogleSignInException catch (error) {
      debugPrint(
        'GoogleSignInException: code=${error.code}, '
        'description=${error.description}, details=${error.details}',
      );
      message = error.code == GoogleSignInExceptionCode.canceled
          ? 'Login dibatalkan atau tidak ada akun yang bisa dipakai. '
                'Periksa konfigurasi OAuth Android dan SHA-1 bila Anda '
                'tidak membatalkan login.'
          : 'Login Google gagal (${error.code.name}): ${error.description}';
    } catch (error, stackTrace) {
      _handleLoginError(error, stackTrace);
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> _loginWithIdToken(String? idToken) async {
    if (busy) return;
    busy = true;
    message = null;
    notifyListeners();
    try {
      await _exchange(idToken);
    } catch (error, stackTrace) {
      _handleLoginError(error, stackTrace);
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> _exchange(String? idToken) async {
    if (idToken == null) {
      throw StateError('ID token kosong. Periksa konfigurasi OAuth client ID.');
    }
    final result = await api.loginWithGoogle(
      idToken: idToken,
      deviceName: kIsWeb
          ? 'Flutter Web'
          : 'Flutter ${defaultTargetPlatform.name}',
    );
    await tokens.save(result.tokens);
    await _loadSatuRuangProfile(
      result.user,
      requireCompletion: result.isNewUser,
    );
  }

  Future<void> _loadSatuRuangProfile(
    AppUser signedInUser, {
    bool requireCompletion = false,
  }) async {
    try {
      profile = await api.getSatuRuangProfile();
      _setStatus(
        profile!.profileCompleted && !requireCompletion
            ? AuthStatus.signedIn
            : AuthStatus.profileIncomplete,
        signedInUser: signedInUser,
      );
    } on ApiException catch (error) {
      if (error.code == 'UNAUTHENTICATED' || error.code == 'ACCOUNT_DISABLED') {
        await _handleSessionError(error);
      } else {
        _setStatus(AuthStatus.restoreFailed, error: _errorText(error));
      }
    }
  }

  Future<void> completeProfile({
    required String fullName,
    required String phoneNumber,
  }) async {
    if (busy) return;
    if (status != AuthStatus.profileIncomplete || user == null) {
      throw StateError('Masuk dengan Google sebelum melengkapi profil.');
    }

    busy = true;
    message = null;
    notifyListeners();
    try {
      profile = await api.updateSatuRuangProfile(
        fullName: fullName,
        phoneNumber: phoneNumber,
      );
      if (!profile!.profileCompleted) {
        throw StateError('Profil masih belum lengkap.');
      }
      _setStatus(AuthStatus.signedIn, signedInUser: user);
    } catch (error, stackTrace) {
      _handleLoginError(error, stackTrace);
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    if (busy) return;
    busy = true;
    message = null;
    notifyListeners();

    final logoutErrors = <String>[];
    try {
      final refreshToken = await tokens.refreshToken();
      if (refreshToken != null) await api.logout(refreshToken);
    } catch (error, stackTrace) {
      debugPrint('Server logout error: $error\n$stackTrace');
      logoutErrors.add('Sesi di server belum dapat dikonfirmasi keluar.');
    }

    try {
      await tokens.clear();
    } catch (error, stackTrace) {
      debugPrint('Local session clear error: $error\n$stackTrace');
      logoutErrors.add('Sesi tersimpan di perangkat gagal dihapus.');
    }

    try {
      await prepareGoogle();
      await GoogleSignIn.instance.signOut();
    } catch (error, stackTrace) {
      debugPrint('Google sign-out error: $error\n$stackTrace');
      logoutErrors.add('Akun Google belum dapat dikeluarkan dari perangkat.');
    }

    busy = false;
    profile = null;
    _setStatus(
      AuthStatus.signedOut,
      error: logoutErrors.isEmpty ? null : logoutErrors.join('\n'),
    );
  }

  void _handleLoginError(Object error, StackTrace stackTrace) {
    debugPrint('Login error: $error\n$stackTrace');
    message = error is ApiException
        ? _errorText(error)
        : error is StateError
        ? error.message
        : 'Login gagal: $error';
  }

  String _errorText(ApiException error) {
    final requestId = error.requestId == null
        ? ''
        : '\n(ID: ${error.requestId})';
    switch (error.code) {
      case ApiException.network:
        return 'Tidak dapat terhubung ke server. Periksa koneksi lalu coba lagi.';
      case 'GOOGLE_TOKEN_INVALID':
        return 'Login Google tidak dapat diverifikasi. Silakan coba lagi.';
      case 'ACCOUNT_DISABLED':
        return 'Akun ini tidak dapat digunakan.';
      case 'RATE_LIMITED':
        return 'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.';
      case 'AUTH_PROVIDER_UNAVAILABLE':
      case 'SERVICE_UNAVAILABLE':
        return 'Layanan sedang sibuk. Coba lagi nanti.';
      default:
        return 'Terjadi kesalahan (${error.code}).$requestId';
    }
  }
}
