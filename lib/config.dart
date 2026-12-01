/// Google Auth Service handles Google ID-token exchange and session refresh.
/// See https://googleservice.nxt.my.id/docs.
const authApiBaseUrl = String.fromEnvironment(
  'AUTH_API_BASE_URL',
  defaultValue: 'https://googleservice.nxt.my.id/api/v1',
);

/// SatuRuang domain API handles app data after authentication.
/// See https://saturuang.nxt.my.id/docs.
const satuRuangApiBaseUrl = String.fromEnvironment(
  'SATURUANG_API_BASE_URL',
  defaultValue: 'https://saturuang.nxt.my.id/api/v1',
);

/// Web OAuth client ID used as the backend ID-token audience.
const googleWebClientId = String.fromEnvironment(
  'GOOGLE_WEB_CLIENT_ID',
  defaultValue:
      '719232078562-i0boknpj6iqfnni8q2e9gsum4cfc2t0b.apps.googleusercontent.com',
);
