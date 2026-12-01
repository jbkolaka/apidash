part of '../work_space_config_tabs.dart';

class _AuthTab extends StatefulWidget {
  const _AuthTab({
    required this.authType,
    required this.token,
    required this.username,
    required this.password,
    required this.apiKeyName,
    required this.apiKeyValue,
    required this.apiKeyAddTo,
    required this.digestUsername,
    required this.digestPassword,
    required this.digestRealm,
    required this.digestNonce,
    required this.digestAlgorithm,
    required this.digestQop,
    required this.digestNonceCount,
    required this.digestClientNonce,
    required this.digestOpaque,
    required this.hawkAuthId,
    required this.hawkAuthKey,
    required this.hawkAlgorithm,
    required this.hawkUser,
    required this.hawkNano,
    required this.hawkExt,
    required this.hawkAppDig,
    required this.hawkTimestamp,
    required this.hawkIncludePayloadHash,
    required this.oauth2CurrentToken,
    required this.oauth2HeaderPrefix,
    required this.oauth2AutoRefreshToken,
    required this.oauth2ShareToken,
    required this.oauth2TokenName,
    required this.oauth2GrantType,
    required this.oauth2CallbackUrl,
    required this.oauth2AuthUrl,
    required this.oauth2AccessTokenUrl,
    required this.oauth2ClientId,
    required this.oauth2ClientSecret,
    required this.oauth2Scope,
    required this.oauth2State,
    required this.oauth2ClientAuthentication,
    required this.oauth2RefreshTokenUrl,
    required this.oauth2AuthRequestParams,
    required this.oauth2TokenRequestParams,
    required this.oauth2RefreshRequestParams,
    required this.oauth1SignatureMethod,
    required this.oauth1ConsumerKey,
    required this.oauth1ConsumerSecret,
    required this.oauth1AccessToken,
    required this.oauth1TokenSecret,
    required this.oauth1CallbackUrl,
    required this.oauth1Verifier,
    required this.oauth1Timestamp,
    required this.oauth1Nonce,
    required this.oauth1Version,
    required this.oauth1Realm,
    required this.oauth1IncludeBodyHash,
    required this.akamaiAccessToken,
    required this.akamaiClientToken,
    required this.akamaiClientSecret,
    required this.akamaiNonce,
    required this.akamaiTimestamp,
    required this.akamaiBaseUrl,
    required this.akamaiHeadersToSign,
    required this.akamaiMaxBodySize,
    required this.awsSignatureSource,
    required this.awsAccessKey,
    required this.awsSecretKey,
    required this.awsRegion,
    required this.awsServiceName,
    required this.awsSessionToken,
    required this.ntlmUsername,
    required this.ntlmPassword,
    required this.ntlmDomain,
    required this.ntlmWorkstation,
    required this.asapAlgorithm,
    required this.asapIssuer,
    required this.asapAudience,
    required this.asapKeyId,
    required this.asapPrivateKey,
    required this.asapSubject,
    required this.asapAdditionalClaims,
    required this.asapExpiry,
    required this.jwtAlgorithm,
    required this.jwtSecret,
    required this.jwtSecretBase64Encoded,
    required this.jwtPayload,
    required this.jwtRequestHeaderPrefix,
    required this.jwtHeaders,
    required this.onAuthTypeChanged,
    required this.onTokenChanged,
    required this.onUsernameChanged,
    required this.onPasswordChanged,
    required this.onApiKeyNameChanged,
    required this.onApiKeyValueChanged,
    required this.onApiKeyAddToChanged,
    required this.onDigestUsernameChanged,
    required this.onDigestPasswordChanged,
    required this.onDigestRealmChanged,
    required this.onDigestNonceChanged,
    required this.onDigestAlgorithmChanged,
    required this.onDigestQopChanged,
    required this.onDigestNonceCountChanged,
    required this.onDigestClientNonceChanged,
    required this.onDigestOpaqueChanged,
    required this.onHawkAuthIdChanged,
    required this.onHawkAuthKeyChanged,
    required this.onHawkAlgorithmChanged,
    required this.onHawkUserChanged,
    required this.onHawkNanoChanged,
    required this.onHawkExtChanged,
    required this.onHawkAppDigChanged,
    required this.onHawkTimestampChanged,
    required this.onHawkIncludePayloadHashChanged,
    required this.onOauth2CurrentTokenChanged,
    required this.onOauth2HeaderPrefixChanged,
    required this.onOauth2AutoRefreshTokenChanged,
    required this.onOauth2ShareTokenChanged,
    required this.onOauth2TokenNameChanged,
    required this.onOauth2GrantTypeChanged,
    required this.onOauth2CallbackUrlChanged,
    required this.onOauth2AuthUrlChanged,
    required this.onOauth2AccessTokenUrlChanged,
    required this.onOauth2ClientIdChanged,
    required this.onOauth2ClientSecretChanged,
    required this.onOauth2ScopeChanged,
    required this.onOauth2StateChanged,
    required this.onOauth2ClientAuthenticationChanged,
    required this.onOauth2RefreshTokenUrlChanged,
    required this.onOauth2AuthRequestParamsChanged,
    required this.onOauth2TokenRequestParamsChanged,
    required this.onOauth2RefreshRequestParamsChanged,
    required this.onOauth1SignatureMethodChanged,
    required this.onOauth1ConsumerKeyChanged,
    required this.onOauth1ConsumerSecretChanged,
    required this.onOauth1AccessTokenChanged,
    required this.onOauth1TokenSecretChanged,
    required this.onOauth1CallbackUrlChanged,
    required this.onOauth1VerifierChanged,
    required this.onOauth1TimestampChanged,
    required this.onOauth1NonceChanged,
    required this.onOauth1VersionChanged,
    required this.onOauth1RealmChanged,
    required this.onOauth1IncludeBodyHashChanged,
    required this.onAkamaiAccessTokenChanged,
    required this.onAkamaiClientTokenChanged,
    required this.onAkamaiClientSecretChanged,
    required this.onAkamaiNonceChanged,
    required this.onAkamaiTimestampChanged,
    required this.onAkamaiBaseUrlChanged,
    required this.onAkamaiHeadersToSignChanged,
    required this.onAkamaiMaxBodySizeChanged,
    required this.onAwsSignatureSourceChanged,
    required this.onAwsAccessKeyChanged,
    required this.onAwsSecretKeyChanged,
    required this.onAwsRegionChanged,
    required this.onAwsServiceNameChanged,
    required this.onAwsSessionTokenChanged,
    required this.onNtlmUsernameChanged,
    required this.onNtlmPasswordChanged,
    required this.onNtlmDomainChanged,
    required this.onNtlmWorkstationChanged,
    required this.onAsapAlgorithmChanged,
    required this.onAsapIssuerChanged,
    required this.onAsapAudienceChanged,
    required this.onAsapKeyIdChanged,
    required this.onAsapPrivateKeyChanged,
    required this.onAsapSubjectChanged,
    required this.onAsapAdditionalClaimsChanged,
    required this.onAsapExpiryChanged,
    required this.onJwtAlgorithmChanged,
    required this.onJwtSecretChanged,
    required this.onJwtSecretBase64EncodedChanged,
    required this.onJwtPayloadChanged,
    required this.onJwtRequestHeaderPrefixChanged,
    required this.onJwtHeadersChanged,
  });

  final WorkspaceAuthType authType;
  final String token;
  final String username;
  final String password;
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
  final ValueChanged<WorkspaceAuthType> onAuthTypeChanged;
  final ValueChanged<String> onTokenChanged;
  final ValueChanged<String> onUsernameChanged;
  final ValueChanged<String> onPasswordChanged;
  final ValueChanged<String> onApiKeyNameChanged;
  final ValueChanged<String> onApiKeyValueChanged;
  final ValueChanged<WorkspaceApiKeyAddTo> onApiKeyAddToChanged;
  final ValueChanged<String> onDigestUsernameChanged;
  final ValueChanged<String> onDigestPasswordChanged;
  final ValueChanged<String> onDigestRealmChanged;
  final ValueChanged<String> onDigestNonceChanged;
  final ValueChanged<WorkspaceDigestAlgorithm> onDigestAlgorithmChanged;
  final ValueChanged<String> onDigestQopChanged;
  final ValueChanged<String> onDigestNonceCountChanged;
  final ValueChanged<String> onDigestClientNonceChanged;
  final ValueChanged<String> onDigestOpaqueChanged;
  final ValueChanged<String> onHawkAuthIdChanged;
  final ValueChanged<String> onHawkAuthKeyChanged;
  final ValueChanged<WorkspaceHawkAlgorithm> onHawkAlgorithmChanged;
  final ValueChanged<String> onHawkUserChanged;
  final ValueChanged<String> onHawkNanoChanged;
  final ValueChanged<String> onHawkExtChanged;
  final ValueChanged<String> onHawkAppDigChanged;
  final ValueChanged<String> onHawkTimestampChanged;
  final ValueChanged<bool> onHawkIncludePayloadHashChanged;
  final ValueChanged<String> onOauth2CurrentTokenChanged;
  final ValueChanged<String> onOauth2HeaderPrefixChanged;
  final ValueChanged<bool> onOauth2AutoRefreshTokenChanged;
  final ValueChanged<bool> onOauth2ShareTokenChanged;
  final ValueChanged<String> onOauth2TokenNameChanged;
  final ValueChanged<WorkspaceOAuth2GrantType> onOauth2GrantTypeChanged;
  final ValueChanged<String> onOauth2CallbackUrlChanged;
  final ValueChanged<String> onOauth2AuthUrlChanged;
  final ValueChanged<String> onOauth2AccessTokenUrlChanged;
  final ValueChanged<String> onOauth2ClientIdChanged;
  final ValueChanged<String> onOauth2ClientSecretChanged;
  final ValueChanged<String> onOauth2ScopeChanged;
  final ValueChanged<String> onOauth2StateChanged;
  final ValueChanged<WorkspaceOAuth2ClientAuthentication>
  onOauth2ClientAuthenticationChanged;
  final ValueChanged<String> onOauth2RefreshTokenUrlChanged;
  final ValueChanged<List<WorkspaceKeyValue>> onOauth2AuthRequestParamsChanged;
  final ValueChanged<List<WorkspaceKeyValue>> onOauth2TokenRequestParamsChanged;
  final ValueChanged<List<WorkspaceKeyValue>>
  onOauth2RefreshRequestParamsChanged;
  final ValueChanged<WorkspaceOAuth1SignatureMethod>
  onOauth1SignatureMethodChanged;
  final ValueChanged<String> onOauth1ConsumerKeyChanged;
  final ValueChanged<String> onOauth1ConsumerSecretChanged;
  final ValueChanged<String> onOauth1AccessTokenChanged;
  final ValueChanged<String> onOauth1TokenSecretChanged;
  final ValueChanged<String> onOauth1CallbackUrlChanged;
  final ValueChanged<String> onOauth1VerifierChanged;
  final ValueChanged<String> onOauth1TimestampChanged;
  final ValueChanged<String> onOauth1NonceChanged;
  final ValueChanged<String> onOauth1VersionChanged;
  final ValueChanged<String> onOauth1RealmChanged;
  final ValueChanged<bool> onOauth1IncludeBodyHashChanged;
  final ValueChanged<String> onAkamaiAccessTokenChanged;
  final ValueChanged<String> onAkamaiClientTokenChanged;
  final ValueChanged<String> onAkamaiClientSecretChanged;
  final ValueChanged<String> onAkamaiNonceChanged;
  final ValueChanged<String> onAkamaiTimestampChanged;
  final ValueChanged<String> onAkamaiBaseUrlChanged;
  final ValueChanged<String> onAkamaiHeadersToSignChanged;
  final ValueChanged<String> onAkamaiMaxBodySizeChanged;
  final ValueChanged<WorkspaceAwsSignatureSource> onAwsSignatureSourceChanged;
  final ValueChanged<String> onAwsAccessKeyChanged;
  final ValueChanged<String> onAwsSecretKeyChanged;
  final ValueChanged<String> onAwsRegionChanged;
  final ValueChanged<String> onAwsServiceNameChanged;
  final ValueChanged<String> onAwsSessionTokenChanged;
  final ValueChanged<String> onNtlmUsernameChanged;
  final ValueChanged<String> onNtlmPasswordChanged;
  final ValueChanged<String> onNtlmDomainChanged;
  final ValueChanged<String> onNtlmWorkstationChanged;
  final ValueChanged<WorkspaceAsapAlgorithm> onAsapAlgorithmChanged;
  final ValueChanged<String> onAsapIssuerChanged;
  final ValueChanged<String> onAsapAudienceChanged;
  final ValueChanged<String> onAsapKeyIdChanged;
  final ValueChanged<String> onAsapPrivateKeyChanged;
  final ValueChanged<String> onAsapSubjectChanged;
  final ValueChanged<String> onAsapAdditionalClaimsChanged;
  final ValueChanged<String> onAsapExpiryChanged;
  final ValueChanged<WorkspaceJwtAlgorithm> onJwtAlgorithmChanged;
  final ValueChanged<String> onJwtSecretChanged;
  final ValueChanged<bool> onJwtSecretBase64EncodedChanged;
  final ValueChanged<String> onJwtPayloadChanged;
  final ValueChanged<String> onJwtRequestHeaderPrefixChanged;
  final ValueChanged<String> onJwtHeadersChanged;

  @override
  State<_AuthTab> createState() => _AuthTabState();
}

class _AuthTabState extends State<_AuthTab> {
  static const _standardTypes = [
    WorkspaceAuthType.oauth2,
    WorkspaceAuthType.apiKey,
    WorkspaceAuthType.basicAuth,
    WorkspaceAuthType.bearerToken,
    WorkspaceAuthType.digestAuth,
    WorkspaceAuthType.hawkAuthentication,
    WorkspaceAuthType.jwtBearer,
    WorkspaceAuthType.oauth1,
  ];

  static const _vendorTypes = [
    WorkspaceAuthType.akamaiEdgegrid,
    WorkspaceAuthType.asap,
    WorkspaceAuthType.awsSignature,
    WorkspaceAuthType.ntlmAuthentication,
  ];

  bool _isAuthMenuOpen = false;
  bool _isApiKeyMenuOpen = false;
  bool _isDigestAlgorithmMenuOpen = false;
  bool _isHawkAlgorithmMenuOpen = false;
  bool _isOauth2TokenMenuOpen = false;
  bool _isOauth2GrantTypeMenuOpen = false;
  bool _isOauth2ClientAuthenticationMenuOpen = false;
  bool _isOauth2AuthRequestKeyMenuOpen = false;
  int _oauth2AuthRequestKeyMenuIndex = -1;
  bool _isOauth1SignatureMethodMenuOpen = false;
  bool _isAwsSignatureSourceMenuOpen = false;
  bool _isAsapAlgorithmMenuOpen = false;
  bool _isJwtAlgorithmMenuOpen = false;
  static const List<String> _oauth2AuthRequestKeyOptions = [
    'client_id',
    'client_secret',
    'code',
    'refresh_token',
    'scope',
    'state',
    'username',
    'token',
    'audience',
    'resource',
    'code_challenge',
    'code_challenge_method',
    'grant_type',
    'iss',
    'sub',
    'aud',
    'exp',
    'nbf',
  ];

  TapGestureRecognizer? _authDocsRecognizer;

  TapGestureRecognizer
  get _authDocsLinkRecognizer => _authDocsRecognizer ??= TapGestureRecognizer()
    ..onTap = () {
      launchUrl(
        Uri.parse(
          'https://learning.postman.com/docs/sending-requests/authorization/',
        ),
      );
    };

  @override
  void dispose() {
    _authDocsRecognizer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight.isFinite
            ? constraints.maxHeight - Spacing.v32px2remSpacing07
            : 0.0;
        final minHeight = availableHeight > 0 ? availableHeight : 0.0;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 280,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Type',
                          style: TypeScale.label01.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                        const SizedBox(height: Spacing.v8px05remSpacing03),
                        Builder(
                          builder: (context) => _buildTrigger(context, tokens),
                        ),
                        const SizedBox(height: 14),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: RichText(
                            text: TextSpan(
                              style: TypeScale.caption01.copyWith(
                                color: tokens.textSecondary,
                                fontFamily: CFonts.primaryRegular,
                              ),
                              children: [
                                const TextSpan(
                                  text:
                                      'The authorization data will be automatically '
                                      'generated when you send the request. ',
                                ),
                                TextSpan(
                                  text: 'Learn more about authorization ↗',
                                  style: TextStyle(color: tokens.linkPrimary),
                                  recognizer: _authDocsLinkRecognizer,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  VerticalDivider(
                    width: 1,
                    thickness: 1,
                    color: tokens.borderSubtle01,
                  ),
                  if (widget.authType == WorkspaceAuthType.none)
                    Expanded(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(
                            Spacing.v16px1remSpacing05,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'No Auth',
                                style: TypeScale.heading03.copyWith(
                                  color: tokens.textPrimary,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              Text(
                                'This request does not use any authorization.',
                                textAlign: TextAlign.center,
                                style: TypeScale.bodyCompact01.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.basicAuth)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'basic',
                                label: 'Username',
                                value: widget.username,
                                onChanged: widget.onUsernameChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'basic',
                                label: 'Password',
                                value: widget.password,
                                obscureText: true,
                                onChanged: widget.onPasswordChanged,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.bearerToken)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'bearer',
                                label: 'Token',
                                value: widget.token,
                                hint: 'Paste bearer token here',
                                onChanged: widget.onTokenChanged,
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.apiKey)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'api-key-name',
                                label: 'Key',
                                value: widget.apiKeyName,
                                onChanged: widget.onApiKeyNameChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'api-key-value',
                                label: 'Value',
                                value: widget.apiKeyValue,
                                onChanged: widget.onApiKeyValueChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _apiKeyAddToRow(tokens),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.digestAuth)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'digest',
                                label: 'Username',
                                value: widget.digestUsername,
                                onChanged: widget.onDigestUsernameChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'digest',
                                label: 'Password',
                                value: widget.digestPassword,
                                obscureText: true,
                                onChanged: widget.onDigestPasswordChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _digestAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType ==
                      WorkspaceAuthType.hawkAuthentication)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'hawk',
                                label: 'Hawk Auth ID',
                                value: widget.hawkAuthId,
                                onChanged: widget.onHawkAuthIdChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'hawk',
                                label: 'Hawk Auth Key',
                                value: widget.hawkAuthKey,
                                onChanged: widget.onHawkAuthKeyChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _hawkAlgorithmRow(tokens),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _hawkAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CCheckbox(
                                  value: widget.hawkIncludePayloadHash,
                                  label: 'Include payload hash',
                                  onChange:
                                      widget.onHawkIncludePayloadHashChanged,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.oauth2)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Token',
                                style: TypeScale.label01.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Token',
                                  value: 'Available Tokens',
                                  isOpen: _isOauth2TokenMenuOpen,
                                  onTap: () => _openOauth2TokenMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-token',
                                label: 'Token',
                                value: widget.oauth2CurrentToken,
                                hint: 'No Tokens Available',
                                onChanged: widget.onOauth2CurrentTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-header-prefix',
                                label: 'Header Prefix',
                                value: widget.oauth2HeaderPrefix,
                                onChanged: widget.onOauth2HeaderPrefixChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _oauth2ToggleRow(
                                tokens: tokens,
                                label: 'Auto-refresh Token',
                                value: widget.oauth2AutoRefreshToken,
                                description:
                                    'Automatically refresh the access token '
                                    'before it expires.',
                                onChanged:
                                    widget.onOauth2AutoRefreshTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _oauth2ToggleRow(
                                tokens: tokens,
                                label: 'Share Token',
                                value: widget.oauth2ShareToken,
                                description:
                                    'Share this token with child requests.',
                                onChanged: widget.onOauth2ShareTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              Text(
                                'Configure New Token',
                                style: TypeScale.heading03.copyWith(
                                  color: tokens.textPrimary,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-token-name',
                                label: 'Token Name',
                                value: widget.oauth2TokenName,
                                hint: 'Enter a token name...',
                                onChanged: widget.onOauth2TokenNameChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Grant type',
                                  value: widget.oauth2GrantType.label,
                                  isOpen: _isOauth2GrantTypeMenuOpen,
                                  onTap: () =>
                                      _openOauth2GrantTypeMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-callback-url',
                                label: 'Callback URL',
                                value: widget.oauth2CallbackUrl,
                                onChanged: widget.onOauth2CallbackUrlChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-auth-url',
                                label: 'Auth URL',
                                value: widget.oauth2AuthUrl,
                                onChanged: widget.onOauth2AuthUrlChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-access-token-url',
                                label: 'Access Token URL',
                                value: widget.oauth2AccessTokenUrl,
                                onChanged: widget.onOauth2AccessTokenUrlChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-client-id',
                                label: 'Client ID',
                                value: widget.oauth2ClientId,
                                onChanged: widget.onOauth2ClientIdChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-client-secret',
                                label: 'Client Secret',
                                value: widget.oauth2ClientSecret,
                                obscureText: true,
                                onChanged: widget.onOauth2ClientSecretChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-scope',
                                label: 'Scope',
                                value: widget.oauth2Scope,
                                hint: 'e.g. read:org',
                                onChanged: widget.onOauth2ScopeChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth2-state',
                                label: 'State',
                                value: widget.oauth2State,
                                onChanged: widget.onOauth2StateChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Client Authentication',
                                  value:
                                      widget.oauth2ClientAuthentication.label,
                                  isOpen: _isOauth2ClientAuthenticationMenuOpen,
                                  onTap: () =>
                                      _openOauth2ClientAuthenticationMenu(
                                        context,
                                      ),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _oauth2AdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              CButton(
                                label: 'Get new access token',
                                kind: CButtonKind.primary,
                                size: CButtonSize.md,
                                expand: true,
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.oauth1)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Signature Method',
                                  value: widget.oauth1SignatureMethod.label,
                                  isOpen: _isOauth1SignatureMethodMenuOpen,
                                  onTap: () =>
                                      _openOauth1SignatureMethodMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth1-consumer-key',
                                label: 'Consumer Key',
                                value: widget.oauth1ConsumerKey,
                                onChanged: widget.onOauth1ConsumerKeyChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth1-consumer-secret',
                                label: 'Consumer Secret',
                                value: widget.oauth1ConsumerSecret,
                                onChanged: widget.onOauth1ConsumerSecretChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth1-access-token',
                                label: 'Access Token',
                                value: widget.oauth1AccessToken,
                                onChanged: widget.onOauth1AccessTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'oauth1-token-secret',
                                label: 'Token Secret',
                                value: widget.oauth1TokenSecret,
                                onChanged: widget.onOauth1TokenSecretChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _oauth1AdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CCheckbox(
                                  value: widget.oauth1IncludeBodyHash,
                                  label: 'Include body hash',
                                  onChange:
                                      widget.onOauth1IncludeBodyHashChanged,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.akamaiEdgegrid)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'akamai-access-token',
                                label: 'Access Token',
                                value: widget.akamaiAccessToken,
                                onChanged: widget.onAkamaiAccessTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'akamai-client-token',
                                label: 'Client Token',
                                value: widget.akamaiClientToken,
                                onChanged: widget.onAkamaiClientTokenChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'akamai-client-secret',
                                label: 'Client Secret',
                                value: widget.akamaiClientSecret,
                                obscureText: true,
                                onChanged: widget.onAkamaiClientSecretChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _akamaiAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.awsSignature)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Source',
                                  value: widget.awsSignatureSource.label,
                                  isOpen: _isAwsSignatureSourceMenuOpen,
                                  onTap: () =>
                                      _openAwsSignatureSourceMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'aws-access-key',
                                label: 'AccessKey',
                                value: widget.awsAccessKey,
                                onChanged: widget.onAwsAccessKeyChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'aws-secret-key',
                                label: 'SecretKey',
                                value: widget.awsSecretKey,
                                obscureText: true,
                                onChanged: widget.onAwsSecretKeyChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _awsAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType ==
                      WorkspaceAuthType.ntlmAuthentication)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'ntlm-username',
                                label: 'Username',
                                value: widget.ntlmUsername,
                                onChanged: widget.onNtlmUsernameChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'ntlm-password',
                                label: 'Password',
                                value: widget.ntlmPassword,
                                obscureText: true,
                                onChanged: widget.onNtlmPasswordChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _ntlmAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.asap)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Algorithm',
                                  value: widget.asapAlgorithm.label,
                                  isOpen: _isAsapAlgorithmMenuOpen,
                                  onTap: () => _openAsapAlgorithmMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'asap-issuer',
                                label: 'Issuer',
                                value: widget.asapIssuer,
                                onChanged: widget.onAsapIssuerChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'asap-audience',
                                label: 'Audience',
                                value: widget.asapAudience,
                                onChanged: widget.onAsapAudienceChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'asap-key-id',
                                label: 'Key ID',
                                value: widget.asapKeyId,
                                onChanged: widget.onAsapKeyIdChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Text(
                                'Private key',
                                style: TypeScale.label01.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              CButton(
                                label: 'Select File',
                                size: CButtonSize.sm,
                                kind: CButtonKind.secondary,
                                onTap: () {},
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  color: tokens.field01,
                                  border: Border.all(
                                    color: tokens.borderSubtle01,
                                  ),
                                ),
                                child: TextField(
                                  controller: TextEditingController(
                                    text: widget.asapPrivateKey,
                                  ),
                                  maxLines: 5,
                                  onChanged: widget.onAsapPrivateKeyChanged,
                                  style: TypeScale.bodyCompact01.copyWith(
                                    color: tokens.textPrimary,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: '-----BEGIN PRIVATE KEY-----',
                                    hintStyle: TypeScale.bodyCompact01.copyWith(
                                      color: tokens.textPlaceholder,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: const EdgeInsets.all(
                                      Spacing.v8px05remSpacing03,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Optional',
                                      content: _asapOptionalContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else if (widget.authType == WorkspaceAuthType.jwtBearer)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: Spacing.v16px1remSpacing05,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 480),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Builder(
                                builder: (context) => _oauth2DropdownRow(
                                  tokens: tokens,
                                  label: 'Algorithm',
                                  value: widget.jwtAlgorithm.label,
                                  isOpen: _isJwtAlgorithmMenuOpen,
                                  onTap: () => _openJwtAlgorithmMenu(context),
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              _credentialFieldRow(
                                tokens: tokens,
                                keyPrefix: 'jwt-secret',
                                label: 'Secret',
                                value: widget.jwtSecret,
                                onChanged: widget.onJwtSecretChanged,
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: CCheckbox(
                                  value: widget.jwtSecretBase64Encoded,
                                  label: 'Secret Base64 encoded',
                                  onChange:
                                      widget.onJwtSecretBase64EncodedChanged,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v16px1remSpacing05,
                              ),
                              Text(
                                'Payload',
                                style: TypeScale.label01.copyWith(
                                  color: tokens.textSecondary,
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v8px05remSpacing03,
                              ),
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  color: tokens.field01,
                                  border: Border.all(
                                    color: tokens.borderSubtle01,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: TextEditingController(
                                          text: widget.jwtPayload,
                                        ),
                                        maxLines: 5,
                                        onChanged: widget.onJwtPayloadChanged,
                                        style: TypeScale.bodyCompact01.copyWith(
                                          color: tokens.textPrimary,
                                        ),
                                        decoration: InputDecoration(
                                          hintText: '{}',
                                          hintStyle: TypeScale.bodyCompact01
                                              .copyWith(
                                                color: tokens.textPlaceholder,
                                              ),
                                          border: InputBorder.none,
                                          contentPadding: const EdgeInsets.all(
                                            Spacing.v8px05remSpacing03,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(
                                        Spacing.v8px05remSpacing03,
                                      ),
                                      child: Text(
                                        '{}',
                                        style: TypeScale.bodyCompact01.copyWith(
                                          color: tokens.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: Spacing.v24px15remSpacing06,
                              ),
                              CAccordion(
                                props: CAccordionProps(
                                  size: CAccordionSize.sm,
                                  items: [
                                    CAccordionItem(
                                      title: 'Advanced configuration',
                                      content: _jwtAdvancedContent(tokens),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    const Expanded(child: SizedBox.shrink()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

}
