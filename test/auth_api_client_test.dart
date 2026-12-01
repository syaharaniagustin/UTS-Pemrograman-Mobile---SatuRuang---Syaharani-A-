import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:saturuang/auth/api_client.dart';
import 'package:saturuang/auth/token_store.dart';

void main() {
  test('exchanges Google ID token with the auth service', () async {
    final client = MockClient((request) async {
      expect(request.method, 'POST');
      expect(request.url.path, '/api/v1/auth/google');
      expect(jsonDecode(request.body), {
        'id_token': 'google-id-token',
        'device_name': 'Flutter test',
      });

      return http.Response(
        jsonEncode({
          'data': {
            'user': {
              'id': 'user-123',
              'email': 'user@example.com',
              'email_verified': true,
              'name': 'Satu Ruang User',
            },
            'tokens': {
              'access_token': 'access-token',
              'refresh_token': 'refresh-token',
              'refresh_expires_at': '2030-01-01T00:00:00Z',
            },
            'is_new_user': false,
          },
        }),
        200,
        headers: {'content-type': 'application/json'},
      );
    });
    final api = ApiClient(
      tokenStore: TokenStore(),
      client: client,
      baseUrl: 'https://auth.example/api/v1',
    );

    final result = await api.loginWithGoogle(
      idToken: 'google-id-token',
      deviceName: 'Flutter test',
    );

    expect(result.user.id, 'user-123');
    expect(result.user.email, 'user@example.com');
    expect(result.tokens.accessToken, 'access-token');
    expect(result.tokens.refreshToken, 'refresh-token');
    expect(result.isNewUser, isFalse);
    client.close();
  });

  test('loads and updates the SatuRuang domain profile with the access token', () async {
    final client = MockClient((request) async {
      expect(request.headers['Authorization'], 'Bearer access-token');
      if (request.method == 'GET') {
        expect(request.url.path, '/api/v1/users/me');
        return http.Response(
          jsonEncode({
            'data': {
              'id': 'profile-123',
              'nama_lengkap': 'Nadia',
              'email': 'nadia@example.com',
              'no_hp': null,
              'profile_completed': false,
            },
            'request_id': 'request-1',
          }),
          200,
        );
      }

      expect(request.method, 'PATCH');
      expect(request.url.path, '/api/v1/users/me');
      expect(jsonDecode(request.body), {
        'nama_lengkap': 'Nadia Putri',
        'no_hp': '+6281234567890',
      });
      return http.Response(
        jsonEncode({
          'data': {
            'id': 'profile-123',
            'nama_lengkap': 'Nadia Putri',
            'email': 'nadia@example.com',
            'no_hp': '+6281234567890',
            'profile_completed': true,
          },
          'request_id': 'request-2',
        }),
        200,
      );
    });
    final api = ApiClient(
      tokenStore: _MemoryTokenStore(),
      client: client,
      domainBaseUrl: 'https://domain.example/api/v1',
    );

    final initial = await api.getSatuRuangProfile();
    expect(initial.profileCompleted, isFalse);

    final updated = await api.updateSatuRuangProfile(
      fullName: 'Nadia Putri',
      phoneNumber: '+6281234567890',
    );
    expect(updated.fullName, 'Nadia Putri');
    expect(updated.profileCompleted, isTrue);
    client.close();
  });
}

class _MemoryTokenStore extends TokenStore {
  @override
  String? get accessToken => 'access-token';
}
