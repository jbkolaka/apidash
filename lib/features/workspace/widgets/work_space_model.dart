import 'package:flutter/material.dart';

import '../../../core/carbon.dart';

enum WorkspaceAuthType {
  oauth2,
  apiKey,
  basicAuth,
  bearerToken,
  digestAuth,
  hawkAuthentication,
  jwtBearer,
  oauth1,
  akamaiEdgegrid,
  asap,
  awsSignature,
  ntlmAuthentication,
  none,
}

extension WorkspaceAuthTypeX on WorkspaceAuthType {
  String get label => switch (this) {
    WorkspaceAuthType.oauth2 => 'OAuth 2.0',
    WorkspaceAuthType.apiKey => 'API Key',
    WorkspaceAuthType.basicAuth => 'Basic Auth',
    WorkspaceAuthType.bearerToken => 'Bearer Token',
    WorkspaceAuthType.digestAuth => 'Digest Auth',
    WorkspaceAuthType.hawkAuthentication => 'Hawk Authentication',
    WorkspaceAuthType.jwtBearer => 'JWT Bearer',
    WorkspaceAuthType.oauth1 => 'OAuth 1.0',
    WorkspaceAuthType.akamaiEdgegrid => 'Akamai EdgeGrid',
    WorkspaceAuthType.asap => 'ASAP (Atlassian)',
    WorkspaceAuthType.awsSignature => 'AWS Signature',
    WorkspaceAuthType.ntlmAuthentication => 'NTLM Authentication',
    WorkspaceAuthType.none => 'No Auth',
  };
}

enum WorkspaceApiKeyAddTo { header, queryParam }

extension WorkspaceApiKeyAddToX on WorkspaceApiKeyAddTo {
  String get label => switch (this) {
    WorkspaceApiKeyAddTo.header => 'Header',
    WorkspaceApiKeyAddTo.queryParam => 'Query Param',
  };
}

enum WorkspaceDigestAlgorithm {
  md5,
  md5Sess,
  sha256,
  sha256Sess,
  sha512256,
  sha512256Sess,
}

extension WorkspaceDigestAlgorithmX on WorkspaceDigestAlgorithm {
  String get label => switch (this) {
    WorkspaceDigestAlgorithm.md5 => 'MD5',
    WorkspaceDigestAlgorithm.md5Sess => 'MD5-sess',
    WorkspaceDigestAlgorithm.sha256 => 'SHA-256',
    WorkspaceDigestAlgorithm.sha256Sess => 'SHA-256-sess',
    WorkspaceDigestAlgorithm.sha512256 => 'SHA-512-256',
    WorkspaceDigestAlgorithm.sha512256Sess => 'SHA-512-256-sess',
  };
}

enum WorkspaceHawkAlgorithm { sha256, sha1 }

extension WorkspaceHawkAlgorithmX on WorkspaceHawkAlgorithm {
  String get label => switch (this) {
    WorkspaceHawkAlgorithm.sha256 => 'SHA-256',
    WorkspaceHawkAlgorithm.sha1 => 'SHA-1',
  };
}

enum WorkspaceOAuth2GrantType {
  authorizationCode,
  authorizationCodeWithPkce,
  implicit,
  passwordCredentials,
  clientCredentials,
}

extension WorkspaceOAuth2GrantTypeX on WorkspaceOAuth2GrantType {
  String get label => switch (this) {
    WorkspaceOAuth2GrantType.authorizationCode => 'Authorization Code',
    WorkspaceOAuth2GrantType.authorizationCodeWithPkce =>
      'Authorization Code (With PKCE)',
    WorkspaceOAuth2GrantType.implicit => 'Implicit',
    WorkspaceOAuth2GrantType.passwordCredentials => 'Password Credentials',
    WorkspaceOAuth2GrantType.clientCredentials => 'Client Credentials',
  };
}

enum WorkspaceOAuth2ClientAuthentication {
  sendAsBasicAuthHeader,
  sendClientCredentialsInBody,
}

extension WorkspaceOAuth2ClientAuthenticationX
    on WorkspaceOAuth2ClientAuthentication {
  String get label => switch (this) {
    WorkspaceOAuth2ClientAuthentication.sendAsBasicAuthHeader =>
      'Send as Basic Auth header',
    WorkspaceOAuth2ClientAuthentication.sendClientCredentialsInBody =>
      'Send client credentials in body',
  };
}

enum WorkspaceOAuth1SignatureMethod {
  hmacSha1,
  hmacSha256,
  hmacSha512,
  rsaSha1,
  rsaSha256,
  rsaSha512,
  plaintext,
}

extension WorkspaceOAuth1SignatureMethodX on WorkspaceOAuth1SignatureMethod {
  String get label => switch (this) {
    WorkspaceOAuth1SignatureMethod.hmacSha1 => 'HMAC-SHA1',
    WorkspaceOAuth1SignatureMethod.hmacSha256 => 'HMAC-SHA256',
    WorkspaceOAuth1SignatureMethod.hmacSha512 => 'HMAC-SHA512',
    WorkspaceOAuth1SignatureMethod.rsaSha1 => 'RSA-SHA1',
    WorkspaceOAuth1SignatureMethod.rsaSha256 => 'RSA-SHA256',
    WorkspaceOAuth1SignatureMethod.rsaSha512 => 'RSA-SHA512',
    WorkspaceOAuth1SignatureMethod.plaintext => 'PLAINTEXT',
  };
}

enum WorkspaceAwsSignatureSource { static, environment }

extension WorkspaceAwsSignatureSourceX on WorkspaceAwsSignatureSource {
  String get label => switch (this) {
    WorkspaceAwsSignatureSource.static => 'Static',
    WorkspaceAwsSignatureSource.environment => 'Environment',
  };
}

enum WorkspaceAsapAlgorithm {
  rs256,
  rs384,
  rs512,
  ps256,
  ps384,
  ps512,
  es256,
  es384,
  es512,
}

extension WorkspaceAsapAlgorithmX on WorkspaceAsapAlgorithm {
  String get label => switch (this) {
    WorkspaceAsapAlgorithm.rs256 => 'RS256',
    WorkspaceAsapAlgorithm.rs384 => 'RS384',
    WorkspaceAsapAlgorithm.rs512 => 'RS512',
    WorkspaceAsapAlgorithm.ps256 => 'PS256',
    WorkspaceAsapAlgorithm.ps384 => 'PS384',
    WorkspaceAsapAlgorithm.ps512 => 'PS512',
    WorkspaceAsapAlgorithm.es256 => 'ES256',
    WorkspaceAsapAlgorithm.es384 => 'ES384',
    WorkspaceAsapAlgorithm.es512 => 'ES512',
  };
}

enum WorkspaceJwtAlgorithm {
  hs256,
  hs384,
  hs512,
  rs256,
  rs384,
  rs512,
  ps256,
  ps384,
  ps512,
  es256,
  es384,
  es512,
}

extension WorkspaceJwtAlgorithmX on WorkspaceJwtAlgorithm {
  String get label => switch (this) {
    WorkspaceJwtAlgorithm.hs256 => 'HS256',
    WorkspaceJwtAlgorithm.hs384 => 'HS384',
    WorkspaceJwtAlgorithm.hs512 => 'HS512',
    WorkspaceJwtAlgorithm.rs256 => 'RS256',
    WorkspaceJwtAlgorithm.rs384 => 'RS384',
    WorkspaceJwtAlgorithm.rs512 => 'RS512',
    WorkspaceJwtAlgorithm.ps256 => 'PS256',
    WorkspaceJwtAlgorithm.ps384 => 'PS384',
    WorkspaceJwtAlgorithm.ps512 => 'PS512',
    WorkspaceJwtAlgorithm.es256 => 'ES256',
    WorkspaceJwtAlgorithm.es384 => 'ES384',
    WorkspaceJwtAlgorithm.es512 => 'ES512',
  };
}

enum WorkspaceBodyType { none, json }

@immutable
class WorkspaceKeyValue {
  const WorkspaceKeyValue({
    required this.key,
    required this.value,
    this.enabled = true,
    this.sendIn,
  });

  final String key;
  final String value;
  final bool enabled;
  final String? sendIn;

  WorkspaceKeyValue copyWith({
    String? key,
    String? value,
    bool? enabled,
    String? sendIn,
  }) {
    return WorkspaceKeyValue(
      key: key ?? this.key,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
      sendIn: sendIn ?? this.sendIn,
    );
  }
}

@immutable
class WorkspaceRequest {
  const WorkspaceRequest({
    required this.id,
    required this.name,
    required this.method,
    required this.url,
    this.queryParams = const [],
    this.headers = const [],
    this.authType = WorkspaceAuthType.none,
    this.bearerToken = '',
    this.basicUsername = '',
    this.basicPassword = '',
    this.apiKeyName = '',
    this.apiKeyValue = '',
    this.apiKeyAddTo = WorkspaceApiKeyAddTo.header,
    this.digestUsername = '',
    this.digestPassword = '',
    this.digestRealm = '',
    this.digestNonce = '',
    this.digestAlgorithm = WorkspaceDigestAlgorithm.md5,
    this.digestQop = '',
    this.digestNonceCount = '',
    this.digestClientNonce = '',
    this.digestOpaque = '',
    this.hawkAuthId = '',
    this.hawkAuthKey = '',
    this.hawkAlgorithm = WorkspaceHawkAlgorithm.sha256,
    this.hawkUser = '',
    this.hawkNano = '',
    this.hawkExt = '',
    this.hawkAppDig = '',
    this.hawkTimestamp = '',
    this.hawkIncludePayloadHash = false,
    this.oauth2CurrentToken = '',
    this.oauth2HeaderPrefix = 'Bearer',
    this.oauth2AutoRefreshToken = false,
    this.oauth2ShareToken = false,
    this.oauth2TokenName = '',
    this.oauth2GrantType = WorkspaceOAuth2GrantType.authorizationCode,
    this.oauth2CallbackUrl = '',
    this.oauth2AuthUrl = '',
    this.oauth2AccessTokenUrl = '',
    this.oauth2ClientId = '',
    this.oauth2ClientSecret = '',
    this.oauth2Scope = '',
    this.oauth2State = '',
    this.oauth2ClientAuthentication =
        WorkspaceOAuth2ClientAuthentication.sendAsBasicAuthHeader,
    this.oauth2RefreshTokenUrl = '',
    this.oauth2AuthRequestParams = const [],
    this.oauth2TokenRequestParams = const [],
    this.oauth2RefreshRequestParams = const [],
    this.oauth1SignatureMethod = WorkspaceOAuth1SignatureMethod.hmacSha1,
    this.oauth1ConsumerKey = '',
    this.oauth1ConsumerSecret = '',
    this.oauth1AccessToken = '',
    this.oauth1TokenSecret = '',
    this.oauth1CallbackUrl = '',
    this.oauth1Verifier = '',
    this.oauth1Timestamp = '',
    this.oauth1Nonce = '',
    this.oauth1Version = '1.0',
    this.oauth1Realm = '',
    this.oauth1IncludeBodyHash = false,
    this.akamaiAccessToken = '',
    this.akamaiClientToken = '',
    this.akamaiClientSecret = '',
    this.akamaiNonce = '',
    this.akamaiTimestamp = '',
    this.akamaiBaseUrl = '',
    this.akamaiHeadersToSign = '',
    this.akamaiMaxBodySize = '',
    this.awsSignatureSource = WorkspaceAwsSignatureSource.static,
    this.awsAccessKey = '',
    this.awsSecretKey = '',
    this.awsRegion = '',
    this.awsServiceName = '',
    this.awsSessionToken = '',
    this.ntlmUsername = '',
    this.ntlmPassword = '',
    this.ntlmDomain = '',
    this.ntlmWorkstation = '',
    this.asapAlgorithm = WorkspaceAsapAlgorithm.rs256,
    this.asapIssuer = '',
    this.asapAudience = '',
    this.asapKeyId = '',
    this.asapPrivateKey = '',
    this.asapSubject = '',
    this.asapAdditionalClaims = '',
    this.asapExpiry = '',
    this.jwtAlgorithm = WorkspaceJwtAlgorithm.hs256,
    this.jwtSecret = '',
    this.jwtSecretBase64Encoded = false,
    this.jwtPayload = '',
    this.jwtRequestHeaderPrefix = 'Bearer',
    this.jwtHeaders = '',
    this.bodyType = WorkspaceBodyType.none,
    this.rawBody = '',
  });

  final String id;
  final String name;
  final String method;
  final String url;
  final List<WorkspaceKeyValue> queryParams;
  final List<WorkspaceKeyValue> headers;
  final WorkspaceAuthType authType;
  final String bearerToken;
  final String basicUsername;
  final String basicPassword;
  final String apiKeyName;
  final String apiKeyValue;
  final WorkspaceApiKeyAddTo apiKeyAddTo;
  final String digestUsername;
  final String digestPassword;
  final String digestRealm;
  final String digestNonce;
  final WorkspaceDigestAlgorithm digestAlgorithm;
  final String digestQop;
  final String digestNonceCount;
  final String digestClientNonce;
  final String digestOpaque;
  final String hawkAuthId;
  final String hawkAuthKey;
  final WorkspaceHawkAlgorithm hawkAlgorithm;
  final String hawkUser;
  final String hawkNano;
  final String hawkExt;
  final String hawkAppDig;
  final String hawkTimestamp;
  final bool hawkIncludePayloadHash;
  final String oauth2CurrentToken;
  final String oauth2HeaderPrefix;
  final bool oauth2AutoRefreshToken;
  final bool oauth2ShareToken;
  final String oauth2TokenName;
  final WorkspaceOAuth2GrantType oauth2GrantType;
  final String oauth2CallbackUrl;
  final String oauth2AuthUrl;
  final String oauth2AccessTokenUrl;
  final String oauth2ClientId;
  final String oauth2ClientSecret;
  final String oauth2Scope;
  final String oauth2State;
  final WorkspaceOAuth2ClientAuthentication oauth2ClientAuthentication;
  final String oauth2RefreshTokenUrl;
  final List<WorkspaceKeyValue> oauth2AuthRequestParams;
  final List<WorkspaceKeyValue> oauth2TokenRequestParams;
  final List<WorkspaceKeyValue> oauth2RefreshRequestParams;
  final WorkspaceOAuth1SignatureMethod oauth1SignatureMethod;
  final String oauth1ConsumerKey;
  final String oauth1ConsumerSecret;
  final String oauth1AccessToken;
  final String oauth1TokenSecret;
  final String oauth1CallbackUrl;
  final String oauth1Verifier;
  final String oauth1Timestamp;
  final String oauth1Nonce;
  final String oauth1Version;
  final String oauth1Realm;
  final bool oauth1IncludeBodyHash;
  final String akamaiAccessToken;
  final String akamaiClientToken;
  final String akamaiClientSecret;
  final String akamaiNonce;
  final String akamaiTimestamp;
  final String akamaiBaseUrl;
  final String akamaiHeadersToSign;
  final String akamaiMaxBodySize;
  final WorkspaceAwsSignatureSource awsSignatureSource;
  final String awsAccessKey;
  final String awsSecretKey;
  final String awsRegion;
  final String awsServiceName;
  final String awsSessionToken;
  final String ntlmUsername;
  final String ntlmPassword;
  final String ntlmDomain;
  final String ntlmWorkstation;
  final WorkspaceAsapAlgorithm asapAlgorithm;
  final String asapIssuer;
  final String asapAudience;
  final String asapKeyId;
  final String asapPrivateKey;
  final String asapSubject;
  final String asapAdditionalClaims;
  final String asapExpiry;
  final WorkspaceJwtAlgorithm jwtAlgorithm;
  final String jwtSecret;
  final bool jwtSecretBase64Encoded;
  final String jwtPayload;
  final String jwtRequestHeaderPrefix;
  final String jwtHeaders;
  final WorkspaceBodyType bodyType;
  final String rawBody;

  WorkspaceRequest copyWith({
    String? id,
    String? name,
    String? method,
    String? url,
    List<WorkspaceKeyValue>? queryParams,
    List<WorkspaceKeyValue>? headers,
    WorkspaceAuthType? authType,
    String? bearerToken,
    String? basicUsername,
    String? basicPassword,
    String? apiKeyName,
    String? apiKeyValue,
    WorkspaceApiKeyAddTo? apiKeyAddTo,
    String? digestUsername,
    String? digestPassword,
    String? digestRealm,
    String? digestNonce,
    WorkspaceDigestAlgorithm? digestAlgorithm,
    String? digestQop,
    String? digestNonceCount,
    String? digestClientNonce,
    String? digestOpaque,
    String? hawkAuthId,
    String? hawkAuthKey,
    WorkspaceHawkAlgorithm? hawkAlgorithm,
    String? hawkUser,
    String? hawkNano,
    String? hawkExt,
    String? hawkAppDig,
    String? hawkTimestamp,
    bool? hawkIncludePayloadHash,
    String? oauth2CurrentToken,
    String? oauth2HeaderPrefix,
    bool? oauth2AutoRefreshToken,
    bool? oauth2ShareToken,
    String? oauth2TokenName,
    WorkspaceOAuth2GrantType? oauth2GrantType,
    String? oauth2CallbackUrl,
    String? oauth2AuthUrl,
    String? oauth2AccessTokenUrl,
    String? oauth2ClientId,
    String? oauth2ClientSecret,
    String? oauth2Scope,
    String? oauth2State,
    WorkspaceOAuth2ClientAuthentication? oauth2ClientAuthentication,
    String? oauth2RefreshTokenUrl,
    List<WorkspaceKeyValue>? oauth2AuthRequestParams,
    List<WorkspaceKeyValue>? oauth2TokenRequestParams,
    List<WorkspaceKeyValue>? oauth2RefreshRequestParams,
    WorkspaceOAuth1SignatureMethod? oauth1SignatureMethod,
    String? oauth1ConsumerKey,
    String? oauth1ConsumerSecret,
    String? oauth1AccessToken,
    String? oauth1TokenSecret,
    String? oauth1CallbackUrl,
    String? oauth1Verifier,
    String? oauth1Timestamp,
    String? oauth1Nonce,
    String? oauth1Version,
    String? oauth1Realm,
    bool? oauth1IncludeBodyHash,
    String? akamaiAccessToken,
    String? akamaiClientToken,
    String? akamaiClientSecret,
    String? akamaiNonce,
    String? akamaiTimestamp,
    String? akamaiBaseUrl,
    String? akamaiHeadersToSign,
    String? akamaiMaxBodySize,
    WorkspaceAwsSignatureSource? awsSignatureSource,
    String? awsAccessKey,
    String? awsSecretKey,
    String? awsRegion,
    String? awsServiceName,
    String? awsSessionToken,
    String? ntlmUsername,
    String? ntlmPassword,
    String? ntlmDomain,
    String? ntlmWorkstation,
    WorkspaceAsapAlgorithm? asapAlgorithm,
    String? asapIssuer,
    String? asapAudience,
    String? asapKeyId,
    String? asapPrivateKey,
    String? asapSubject,
    String? asapAdditionalClaims,
    String? asapExpiry,
    WorkspaceJwtAlgorithm? jwtAlgorithm,
    String? jwtSecret,
    bool? jwtSecretBase64Encoded,
    String? jwtPayload,
    String? jwtRequestHeaderPrefix,
    String? jwtHeaders,
    WorkspaceBodyType? bodyType,
    String? rawBody,
  }) {
    return WorkspaceRequest(
      id: id ?? this.id,
      name: name ?? this.name,
      method: method ?? this.method,
      url: url ?? this.url,
      queryParams: queryParams ?? this.queryParams,
      headers: headers ?? this.headers,
      authType: authType ?? this.authType,
      bearerToken: bearerToken ?? this.bearerToken,
      basicUsername: basicUsername ?? this.basicUsername,
      basicPassword: basicPassword ?? this.basicPassword,
      apiKeyName: apiKeyName ?? this.apiKeyName,
      apiKeyValue: apiKeyValue ?? this.apiKeyValue,
      apiKeyAddTo: apiKeyAddTo ?? this.apiKeyAddTo,
      digestUsername: digestUsername ?? this.digestUsername,
      digestPassword: digestPassword ?? this.digestPassword,
      digestRealm: digestRealm ?? this.digestRealm,
      digestNonce: digestNonce ?? this.digestNonce,
      digestAlgorithm: digestAlgorithm ?? this.digestAlgorithm,
      digestQop: digestQop ?? this.digestQop,
      digestNonceCount: digestNonceCount ?? this.digestNonceCount,
      digestClientNonce: digestClientNonce ?? this.digestClientNonce,
      digestOpaque: digestOpaque ?? this.digestOpaque,
      hawkAuthId: hawkAuthId ?? this.hawkAuthId,
      hawkAuthKey: hawkAuthKey ?? this.hawkAuthKey,
      hawkAlgorithm: hawkAlgorithm ?? this.hawkAlgorithm,
      hawkUser: hawkUser ?? this.hawkUser,
      hawkNano: hawkNano ?? this.hawkNano,
      hawkExt: hawkExt ?? this.hawkExt,
      hawkAppDig: hawkAppDig ?? this.hawkAppDig,
      hawkTimestamp: hawkTimestamp ?? this.hawkTimestamp,
      hawkIncludePayloadHash:
          hawkIncludePayloadHash ?? this.hawkIncludePayloadHash,
      oauth2CurrentToken: oauth2CurrentToken ?? this.oauth2CurrentToken,
      oauth2HeaderPrefix: oauth2HeaderPrefix ?? this.oauth2HeaderPrefix,
      oauth2AutoRefreshToken:
          oauth2AutoRefreshToken ?? this.oauth2AutoRefreshToken,
      oauth2ShareToken: oauth2ShareToken ?? this.oauth2ShareToken,
      oauth2TokenName: oauth2TokenName ?? this.oauth2TokenName,
      oauth2GrantType: oauth2GrantType ?? this.oauth2GrantType,
      oauth2CallbackUrl: oauth2CallbackUrl ?? this.oauth2CallbackUrl,
      oauth2AuthUrl: oauth2AuthUrl ?? this.oauth2AuthUrl,
      oauth2AccessTokenUrl: oauth2AccessTokenUrl ?? this.oauth2AccessTokenUrl,
      oauth2ClientId: oauth2ClientId ?? this.oauth2ClientId,
      oauth2ClientSecret: oauth2ClientSecret ?? this.oauth2ClientSecret,
      oauth2Scope: oauth2Scope ?? this.oauth2Scope,
      oauth2State: oauth2State ?? this.oauth2State,
      oauth2ClientAuthentication:
          oauth2ClientAuthentication ?? this.oauth2ClientAuthentication,
      oauth2RefreshTokenUrl:
          oauth2RefreshTokenUrl ?? this.oauth2RefreshTokenUrl,
      oauth2AuthRequestParams:
          oauth2AuthRequestParams ?? this.oauth2AuthRequestParams,
      oauth2TokenRequestParams:
          oauth2TokenRequestParams ?? this.oauth2TokenRequestParams,
      oauth2RefreshRequestParams:
          oauth2RefreshRequestParams ?? this.oauth2RefreshRequestParams,
      oauth1SignatureMethod:
          oauth1SignatureMethod ?? this.oauth1SignatureMethod,
      oauth1ConsumerKey: oauth1ConsumerKey ?? this.oauth1ConsumerKey,
      oauth1ConsumerSecret: oauth1ConsumerSecret ?? this.oauth1ConsumerSecret,
      oauth1AccessToken: oauth1AccessToken ?? this.oauth1AccessToken,
      oauth1TokenSecret: oauth1TokenSecret ?? this.oauth1TokenSecret,
      oauth1CallbackUrl: oauth1CallbackUrl ?? this.oauth1CallbackUrl,
      oauth1Verifier: oauth1Verifier ?? this.oauth1Verifier,
      oauth1Timestamp: oauth1Timestamp ?? this.oauth1Timestamp,
      oauth1Nonce: oauth1Nonce ?? this.oauth1Nonce,
      oauth1Version: oauth1Version ?? this.oauth1Version,
      oauth1Realm: oauth1Realm ?? this.oauth1Realm,
      oauth1IncludeBodyHash:
          oauth1IncludeBodyHash ?? this.oauth1IncludeBodyHash,
      akamaiAccessToken: akamaiAccessToken ?? this.akamaiAccessToken,
      akamaiClientToken: akamaiClientToken ?? this.akamaiClientToken,
      akamaiClientSecret: akamaiClientSecret ?? this.akamaiClientSecret,
      akamaiNonce: akamaiNonce ?? this.akamaiNonce,
      akamaiTimestamp: akamaiTimestamp ?? this.akamaiTimestamp,
      akamaiBaseUrl: akamaiBaseUrl ?? this.akamaiBaseUrl,
      akamaiHeadersToSign: akamaiHeadersToSign ?? this.akamaiHeadersToSign,
      akamaiMaxBodySize: akamaiMaxBodySize ?? this.akamaiMaxBodySize,
      awsSignatureSource: awsSignatureSource ?? this.awsSignatureSource,
      awsAccessKey: awsAccessKey ?? this.awsAccessKey,
      awsSecretKey: awsSecretKey ?? this.awsSecretKey,
      awsRegion: awsRegion ?? this.awsRegion,
      awsServiceName: awsServiceName ?? this.awsServiceName,
      awsSessionToken: awsSessionToken ?? this.awsSessionToken,
      ntlmUsername: ntlmUsername ?? this.ntlmUsername,
      ntlmPassword: ntlmPassword ?? this.ntlmPassword,
      ntlmDomain: ntlmDomain ?? this.ntlmDomain,
      ntlmWorkstation: ntlmWorkstation ?? this.ntlmWorkstation,
      asapAlgorithm: asapAlgorithm ?? this.asapAlgorithm,
      asapIssuer: asapIssuer ?? this.asapIssuer,
      asapAudience: asapAudience ?? this.asapAudience,
      asapKeyId: asapKeyId ?? this.asapKeyId,
      asapPrivateKey: asapPrivateKey ?? this.asapPrivateKey,
      asapSubject: asapSubject ?? this.asapSubject,
      asapAdditionalClaims: asapAdditionalClaims ?? this.asapAdditionalClaims,
      asapExpiry: asapExpiry ?? this.asapExpiry,
      jwtAlgorithm: jwtAlgorithm ?? this.jwtAlgorithm,
      jwtSecret: jwtSecret ?? this.jwtSecret,
      jwtSecretBase64Encoded:
          jwtSecretBase64Encoded ?? this.jwtSecretBase64Encoded,
      jwtPayload: jwtPayload ?? this.jwtPayload,
      jwtRequestHeaderPrefix:
          jwtRequestHeaderPrefix ?? this.jwtRequestHeaderPrefix,
      jwtHeaders: jwtHeaders ?? this.jwtHeaders,
      bodyType: bodyType ?? this.bodyType,
      rawBody: rawBody ?? this.rawBody,
    );
  }
}

@immutable
class WorkspaceCollection {
  const WorkspaceCollection({required this.name, required this.requests});

  final String name;
  final List<WorkspaceRequest> requests;
}

@immutable
class WorkspaceEnvironment {
  const WorkspaceEnvironment({required this.name, required this.variables});

  final String name;
  final int variables;
}

@immutable
class WorkspaceResponse {
  const WorkspaceResponse({
    required this.statusCode,
    required this.statusMessage,
    required this.timeMs,
    required this.size,
    required this.body,
    required this.headers,
  });

  final int statusCode;
  final String statusMessage;
  final int timeMs;
  final String size;
  final String body;
  final Map<String, String> headers;

  String get statusLabel => '$statusCode $statusMessage';
}

Color workspaceMethodColor(String method, AppThemeTokens tokens) {
  return switch (method.toUpperCase()) {
    'GET' => tokens.supportSuccess,
    'POST' => tokens.supportWarning,
    'PUT' => tokens.supportInfo,
    'DELETE' => tokens.supportError,
    'PATCH' => tokens.linkPrimary,
    _ => tokens.textSecondary,
  };
}

Color workspaceStatusColor(int statusCode, AppThemeTokens tokens) {
  if (statusCode >= 200 && statusCode < 300) return tokens.supportSuccess;
  if (statusCode >= 300 && statusCode < 400) return tokens.supportInfo;
  if (statusCode >= 400 && statusCode < 500) return tokens.supportWarning;
  return tokens.supportError;
}

List<WorkspaceRequest> workspaceSeedRequests() {
  return [
    WorkspaceRequest(
      id: 'req-get-users',
      name: 'Get Users List',
      method: 'GET',
      url: 'https://jsonplaceholder.typicode.com/users',
      authType: WorkspaceAuthType.akamaiEdgegrid,
      queryParams: const [
        WorkspaceKeyValue(key: 'page', value: '1'),
        WorkspaceKeyValue(key: 'limit', value: '10'),
      ],
      headers: const [
        WorkspaceKeyValue(key: 'Accept', value: 'application/json'),
        WorkspaceKeyValue(key: 'Cache-Control', value: 'no-cache'),
        WorkspaceKeyValue(key: 'Content-Type', value: 'application/json'),
        WorkspaceKeyValue(key: 'User-Agent', value: 'API Dash Workspace'),
        WorkspaceKeyValue(key: 'X-Api-Version', value: 'v1'),
        WorkspaceKeyValue(key: 'X-Request-Id', value: 'req-get-users'),
        WorkspaceKeyValue(key: 'Accept-Language', value: 'en-US'),
      ],
    ),
    WorkspaceRequest(
      id: 'req-create-user',
      name: 'Create User',
      method: 'POST',
      url: 'https://jsonplaceholder.typicode.com/users',
      bodyType: WorkspaceBodyType.json,
      rawBody: '{\n  "name": "Jane Doe",\n  "username": "jdoe"\n}',
    ),
    WorkspaceRequest(
      id: 'req-get-posts',
      name: 'Get Posts',
      method: 'GET',
      url: 'https://jsonplaceholder.typicode.com/posts',
    ),
    WorkspaceRequest(
      id: 'req-delete-post',
      name: 'Delete Post',
      method: 'DELETE',
      url: 'https://jsonplaceholder.typicode.com/posts/1',
    ),
  ];
}

WorkspaceRequest workspaceVaultAuthRequest() {
  return const WorkspaceRequest(
    id: 'hist-vault-auth',
    name: 'Vault Auth',
    method: 'POST',
    url: 'http://127.0.0.1:10534/oauth/token',
  );
}

List<WorkspaceCollection> workspaceSeedCollections(
  List<WorkspaceRequest> requests,
) {
  return [WorkspaceCollection(name: 'Core Services API', requests: requests)];
}

List<WorkspaceEnvironment> workspaceSeedEnvironments() {
  return const [
    WorkspaceEnvironment(name: 'Production', variables: 2),
    WorkspaceEnvironment(name: 'Staging', variables: 1),
  ];
}

WorkspaceResponse workspaceSampleResponse() {
  return const WorkspaceResponse(
    statusCode: 200,
    statusMessage: 'OK',
    timeMs: 142,
    size: '1.8 KB',
    body:
        '[\n'
        '  {\n'
        '    "id": 1,\n'
        '    "name": "Leanne Graham",\n'
        '    "username": "Bret",\n'
        '    "email": "Sincere@april.biz"\n'
        '  },\n'
        '  {\n'
        '    "id": 2,\n'
        '    "name": "Ervin Howell",\n'
        '    "username": "Antonette",\n'
        '    "email": "Shanna@melissa.tv"\n'
        '  }\n'
        ']',
    headers: {
      'content-type': 'application/json; charset=utf-8',
      'server': 'cloudflare',
      'x-powered-by': 'Express',
    },
  );
}
