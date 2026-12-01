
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

