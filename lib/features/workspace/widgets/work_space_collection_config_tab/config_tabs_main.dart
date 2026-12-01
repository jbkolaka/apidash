part of 'work_space_config_tabs.dart';

class WorkSpaceConfigTabs extends StatefulWidget {
  const WorkSpaceConfigTabs({
    super.key,
    required this.request,
    required this.onQueryParamsChanged,
    required this.onHeadersChanged,
    required this.onAuthTypeChanged,
    required this.onBearerTokenChanged,
    required this.onBasicUsernameChanged,
    required this.onBasicPasswordChanged,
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
    required this.onBodyTypeChanged,
    required this.onBodyChanged,
  });

  final WorkspaceRequest request;
  final ValueChanged<List<WorkspaceKeyValue>> onQueryParamsChanged;
  final ValueChanged<List<WorkspaceKeyValue>> onHeadersChanged;
  final ValueChanged<WorkspaceAuthType> onAuthTypeChanged;
  final ValueChanged<String> onBearerTokenChanged;
  final ValueChanged<String> onBasicUsernameChanged;
  final ValueChanged<String> onBasicPasswordChanged;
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
  final ValueChanged<WorkspaceBodyType> onBodyTypeChanged;
  final ValueChanged<String> onBodyChanged;

  @override
  State<WorkSpaceConfigTabs> createState() => _WorkSpaceConfigTabsState();
}

class _WorkSpaceConfigTabsState extends State<WorkSpaceConfigTabs> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    final request = widget.request;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CContentSwitcher(
          props: CContentSwitcherProps(
            size: CContentSwitcherSize.sm,
            initialIndex: _selectedIndex,
            options: [
              const CContentSwitcherOption(label: 'Docs'),
              const CContentSwitcherOption(label: 'Params'),
              const CContentSwitcherOption(label: 'Authorization'),
              CContentSwitcherOption(
                label: 'Headers (${request.headers.length})',
              ),
              const CContentSwitcherOption(label: 'Body'),
              const CContentSwitcherOption(label: 'Scripts'),
              const CContentSwitcherOption(label: 'Settings'),
            ],
            onSelectionChanged: (index) =>
                setState(() => _selectedIndex = index),
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _selectedIndex,
            children: [
              _DocsTab(request: request),
              _KeyValueTab(
                title: 'Query parameters',
                items: request.queryParams,
                onAdd: () => widget.onQueryParamsChanged([
                  ...request.queryParams,
                  const WorkspaceKeyValue(key: '', value: ''),
                ]),
                onChanged: (index, item) {
                  final items = [...request.queryParams];
                  items[index] = item;
                  widget.onQueryParamsChanged(items);
                },
                onRemove: (index) {
                  final items = [...request.queryParams]..removeAt(index);
                  widget.onQueryParamsChanged(items);
                },
              ),
              _AuthTab(
                authType: request.authType,
                token: request.bearerToken,
                username: request.basicUsername,
                password: request.basicPassword,
                apiKeyName: request.apiKeyName,
                apiKeyValue: request.apiKeyValue,
                apiKeyAddTo: request.apiKeyAddTo,
                digestUsername: request.digestUsername,
                digestPassword: request.digestPassword,
                digestRealm: request.digestRealm,
                digestNonce: request.digestNonce,
                digestAlgorithm: request.digestAlgorithm,
                digestQop: request.digestQop,
                digestNonceCount: request.digestNonceCount,
                digestClientNonce: request.digestClientNonce,
                digestOpaque: request.digestOpaque,
                hawkAuthId: request.hawkAuthId,
                hawkAuthKey: request.hawkAuthKey,
                hawkAlgorithm: request.hawkAlgorithm,
                hawkUser: request.hawkUser,
                hawkNano: request.hawkNano,
                hawkExt: request.hawkExt,
                hawkAppDig: request.hawkAppDig,
                hawkTimestamp: request.hawkTimestamp,
                hawkIncludePayloadHash: request.hawkIncludePayloadHash,
                oauth2CurrentToken: request.oauth2CurrentToken,
                oauth2HeaderPrefix: request.oauth2HeaderPrefix,
                oauth2AutoRefreshToken: request.oauth2AutoRefreshToken,
                oauth2ShareToken: request.oauth2ShareToken,
                oauth2TokenName: request.oauth2TokenName,
                oauth2GrantType: request.oauth2GrantType,
                oauth2CallbackUrl: request.oauth2CallbackUrl,
                oauth2AuthUrl: request.oauth2AuthUrl,
                oauth2AccessTokenUrl: request.oauth2AccessTokenUrl,
                oauth2ClientId: request.oauth2ClientId,
                oauth2ClientSecret: request.oauth2ClientSecret,
                oauth2Scope: request.oauth2Scope,
                oauth2State: request.oauth2State,
                oauth2ClientAuthentication: request.oauth2ClientAuthentication,
                oauth2RefreshTokenUrl: request.oauth2RefreshTokenUrl,
                oauth2AuthRequestParams: request.oauth2AuthRequestParams,
                oauth2TokenRequestParams: request.oauth2TokenRequestParams,
                oauth2RefreshRequestParams: request.oauth2RefreshRequestParams,
                oauth1SignatureMethod: request.oauth1SignatureMethod,
                oauth1ConsumerKey: request.oauth1ConsumerKey,
                oauth1ConsumerSecret: request.oauth1ConsumerSecret,
                oauth1AccessToken: request.oauth1AccessToken,
                oauth1TokenSecret: request.oauth1TokenSecret,
                oauth1CallbackUrl: request.oauth1CallbackUrl,
                oauth1Verifier: request.oauth1Verifier,
                oauth1Timestamp: request.oauth1Timestamp,
                oauth1Nonce: request.oauth1Nonce,
                oauth1Version: request.oauth1Version,
                oauth1Realm: request.oauth1Realm,
                oauth1IncludeBodyHash: request.oauth1IncludeBodyHash,
                akamaiAccessToken: request.akamaiAccessToken,
                akamaiClientToken: request.akamaiClientToken,
                akamaiClientSecret: request.akamaiClientSecret,
                akamaiNonce: request.akamaiNonce,
                akamaiTimestamp: request.akamaiTimestamp,
                akamaiBaseUrl: request.akamaiBaseUrl,
                akamaiHeadersToSign: request.akamaiHeadersToSign,
                akamaiMaxBodySize: request.akamaiMaxBodySize,
                awsSignatureSource: request.awsSignatureSource,
                awsAccessKey: request.awsAccessKey,
                awsSecretKey: request.awsSecretKey,
                awsRegion: request.awsRegion,
                awsServiceName: request.awsServiceName,
                awsSessionToken: request.awsSessionToken,
                ntlmUsername: request.ntlmUsername,
                ntlmPassword: request.ntlmPassword,
                ntlmDomain: request.ntlmDomain,
                ntlmWorkstation: request.ntlmWorkstation,
                asapAlgorithm: request.asapAlgorithm,
                asapIssuer: request.asapIssuer,
                asapAudience: request.asapAudience,
                asapKeyId: request.asapKeyId,
                asapPrivateKey: request.asapPrivateKey,
                asapSubject: request.asapSubject,
                asapAdditionalClaims: request.asapAdditionalClaims,
                asapExpiry: request.asapExpiry,
                jwtAlgorithm: request.jwtAlgorithm,
                jwtSecret: request.jwtSecret,
                jwtSecretBase64Encoded: request.jwtSecretBase64Encoded,
                jwtPayload: request.jwtPayload,
                jwtRequestHeaderPrefix: request.jwtRequestHeaderPrefix,
                jwtHeaders: request.jwtHeaders,
                onAuthTypeChanged: widget.onAuthTypeChanged,
                onTokenChanged: widget.onBearerTokenChanged,
                onUsernameChanged: widget.onBasicUsernameChanged,
                onPasswordChanged: widget.onBasicPasswordChanged,
                onApiKeyNameChanged: widget.onApiKeyNameChanged,
                onApiKeyValueChanged: widget.onApiKeyValueChanged,
                onApiKeyAddToChanged: widget.onApiKeyAddToChanged,
                onDigestUsernameChanged: widget.onDigestUsernameChanged,
                onDigestPasswordChanged: widget.onDigestPasswordChanged,
                onDigestRealmChanged: widget.onDigestRealmChanged,
                onDigestNonceChanged: widget.onDigestNonceChanged,
                onDigestAlgorithmChanged: widget.onDigestAlgorithmChanged,
                onDigestQopChanged: widget.onDigestQopChanged,
                onDigestNonceCountChanged: widget.onDigestNonceCountChanged,
                onDigestClientNonceChanged: widget.onDigestClientNonceChanged,
                onDigestOpaqueChanged: widget.onDigestOpaqueChanged,
                onHawkAuthIdChanged: widget.onHawkAuthIdChanged,
                onHawkAuthKeyChanged: widget.onHawkAuthKeyChanged,
                onHawkAlgorithmChanged: widget.onHawkAlgorithmChanged,
                onHawkUserChanged: widget.onHawkUserChanged,
                onHawkNanoChanged: widget.onHawkNanoChanged,
                onHawkExtChanged: widget.onHawkExtChanged,
                onHawkAppDigChanged: widget.onHawkAppDigChanged,
                onHawkTimestampChanged: widget.onHawkTimestampChanged,
                onHawkIncludePayloadHashChanged:
                    widget.onHawkIncludePayloadHashChanged,
                onOauth2CurrentTokenChanged: widget.onOauth2CurrentTokenChanged,
                onOauth2HeaderPrefixChanged: widget.onOauth2HeaderPrefixChanged,
                onOauth2AutoRefreshTokenChanged:
                    widget.onOauth2AutoRefreshTokenChanged,
                onOauth2ShareTokenChanged: widget.onOauth2ShareTokenChanged,
                onOauth2TokenNameChanged: widget.onOauth2TokenNameChanged,
                onOauth2GrantTypeChanged: widget.onOauth2GrantTypeChanged,
                onOauth2CallbackUrlChanged: widget.onOauth2CallbackUrlChanged,
                onOauth2AuthUrlChanged: widget.onOauth2AuthUrlChanged,
                onOauth2AccessTokenUrlChanged:
                    widget.onOauth2AccessTokenUrlChanged,
                onOauth2ClientIdChanged: widget.onOauth2ClientIdChanged,
                onOauth2ClientSecretChanged: widget.onOauth2ClientSecretChanged,
                onOauth2ScopeChanged: widget.onOauth2ScopeChanged,
                onOauth2StateChanged: widget.onOauth2StateChanged,
                onOauth2ClientAuthenticationChanged:
                    widget.onOauth2ClientAuthenticationChanged,
                onOauth2RefreshTokenUrlChanged:
                    widget.onOauth2RefreshTokenUrlChanged,
                onOauth2AuthRequestParamsChanged:
                    widget.onOauth2AuthRequestParamsChanged,
                onOauth2TokenRequestParamsChanged:
                    widget.onOauth2TokenRequestParamsChanged,
                onOauth2RefreshRequestParamsChanged:
                    widget.onOauth2RefreshRequestParamsChanged,
                onOauth1SignatureMethodChanged:
                    widget.onOauth1SignatureMethodChanged,
                onOauth1ConsumerKeyChanged: widget.onOauth1ConsumerKeyChanged,
                onOauth1ConsumerSecretChanged:
                    widget.onOauth1ConsumerSecretChanged,
                onOauth1AccessTokenChanged: widget.onOauth1AccessTokenChanged,
                onOauth1TokenSecretChanged: widget.onOauth1TokenSecretChanged,
                onOauth1CallbackUrlChanged: widget.onOauth1CallbackUrlChanged,
                onOauth1VerifierChanged: widget.onOauth1VerifierChanged,
                onOauth1TimestampChanged: widget.onOauth1TimestampChanged,
                onOauth1NonceChanged: widget.onOauth1NonceChanged,
                onOauth1VersionChanged: widget.onOauth1VersionChanged,
                onOauth1RealmChanged: widget.onOauth1RealmChanged,
                onOauth1IncludeBodyHashChanged:
                    widget.onOauth1IncludeBodyHashChanged,
                onAkamaiAccessTokenChanged: widget.onAkamaiAccessTokenChanged,
                onAkamaiClientTokenChanged: widget.onAkamaiClientTokenChanged,
                onAkamaiClientSecretChanged: widget.onAkamaiClientSecretChanged,
                onAkamaiNonceChanged: widget.onAkamaiNonceChanged,
                onAkamaiTimestampChanged: widget.onAkamaiTimestampChanged,
                onAkamaiBaseUrlChanged: widget.onAkamaiBaseUrlChanged,
                onAkamaiHeadersToSignChanged:
                    widget.onAkamaiHeadersToSignChanged,
                onAkamaiMaxBodySizeChanged: widget.onAkamaiMaxBodySizeChanged,
                onAwsSignatureSourceChanged: widget.onAwsSignatureSourceChanged,
                onAwsAccessKeyChanged: widget.onAwsAccessKeyChanged,
                onAwsSecretKeyChanged: widget.onAwsSecretKeyChanged,
                onAwsRegionChanged: widget.onAwsRegionChanged,
                onAwsServiceNameChanged: widget.onAwsServiceNameChanged,
                onAwsSessionTokenChanged: widget.onAwsSessionTokenChanged,
                onNtlmUsernameChanged: widget.onNtlmUsernameChanged,
                onNtlmPasswordChanged: widget.onNtlmPasswordChanged,
                onNtlmDomainChanged: widget.onNtlmDomainChanged,
                onNtlmWorkstationChanged: widget.onNtlmWorkstationChanged,
                onAsapAlgorithmChanged: widget.onAsapAlgorithmChanged,
                onAsapIssuerChanged: widget.onAsapIssuerChanged,
                onAsapAudienceChanged: widget.onAsapAudienceChanged,
                onAsapKeyIdChanged: widget.onAsapKeyIdChanged,
                onAsapPrivateKeyChanged: widget.onAsapPrivateKeyChanged,
                onAsapSubjectChanged: widget.onAsapSubjectChanged,
                onAsapAdditionalClaimsChanged:
                    widget.onAsapAdditionalClaimsChanged,
                onAsapExpiryChanged: widget.onAsapExpiryChanged,
                onJwtAlgorithmChanged: widget.onJwtAlgorithmChanged,
                onJwtSecretChanged: widget.onJwtSecretChanged,
                onJwtSecretBase64EncodedChanged:
                    widget.onJwtSecretBase64EncodedChanged,
                onJwtPayloadChanged: widget.onJwtPayloadChanged,
                onJwtRequestHeaderPrefixChanged:
                    widget.onJwtRequestHeaderPrefixChanged,
                onJwtHeadersChanged: widget.onJwtHeadersChanged,
              ),
              _KeyValueTab(
                title: 'Headers',
                items: request.headers,
                onAdd: () => widget.onHeadersChanged([
                  ...request.headers,
                  const WorkspaceKeyValue(key: '', value: ''),
                ]),
                onChanged: (index, item) {
                  final items = [...request.headers];
                  items[index] = item;
                  widget.onHeadersChanged(items);
                },
                onRemove: (index) {
                  final items = [...request.headers]..removeAt(index);
                  widget.onHeadersChanged(items);
                },
              ),
              _BodyTab(
                bodyType: request.bodyType,
                body: request.rawBody,
                onBodyTypeChanged: widget.onBodyTypeChanged,
                onBodyChanged: widget.onBodyChanged,
              ),
              const _ScriptsTab(),
              const _SettingsTab(),
            ],
          ),
        ),
      ],
    );
  }
}

