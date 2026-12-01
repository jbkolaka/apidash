import 'enums.dart';
import 'workspace_key_value.dart';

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

