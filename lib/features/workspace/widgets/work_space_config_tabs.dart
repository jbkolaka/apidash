import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/carbon.dart';
import 'work_space_model.dart';
import 'work_space_tooltip_label.dart';

/// Request configuration tabs: params, authorization, headers, body, settings.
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

class _DocsTab extends StatelessWidget {
  const _DocsTab({required this.request});

  final WorkspaceRequest request;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: CMdWriter(
        key: ValueKey(request.id),
        initialMarkdown: _initialDocs(request),
        compact: true,
      ),
    );
  }

  String _initialDocs(WorkspaceRequest request) {
    return '# ${request.name}\n\n'
        '${request.method} `${request.url}`\n\n'
        'Add a description for this request so your team knows what it does.\n';
  }
}

class _ScriptsTab extends StatefulWidget {
  const _ScriptsTab();

  @override
  State<_ScriptsTab> createState() => _ScriptsTabState();
}

class _ScriptsTabState extends State<_ScriptsTab> {
  final TextEditingController _preRequestController = TextEditingController();
  final TextEditingController _postResponseController = TextEditingController();

  @override
  void dispose() {
    _preRequestController.dispose();
    _postResponseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Scripts',
            style: TypeScale.heading03.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          Text(
            'Pre-request',
            style: TypeScale.label01.copyWith(
              color: tokens.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          _ScriptBox(
            controller: _preRequestController,
            hint: '// Runs before the request is sent',
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          Text(
            'Post-response',
            style: TypeScale.label01.copyWith(
              color: tokens.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          _ScriptBox(
            controller: _postResponseController,
            hint: '// Runs after the response is received',
          ),
        ],
      ),
    );
  }
}

class _ScriptBox extends StatelessWidget {
  const _ScriptBox({required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Container(
      height: 96,
      padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
      decoration: BoxDecoration(
        color: tokens.field01,
        border: Border.all(color: tokens.borderSubtle01),
      ),
      child: TextField(
        controller: controller,
        maxLines: null,
        expands: true,
        style: TypeScale.bodyCompact01.copyWith(color: tokens.textPrimary),
        cursorColor: tokens.textPrimary,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TypeScale.bodyCompact01.copyWith(
            color: tokens.textPlaceholder,
          ),
        ),
      ),
    );
  }
}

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

  Widget _buildTrigger(BuildContext context, AppThemeTokens tokens) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openAuthMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: 280,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isAuthMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.authType.label,
                  overflow: TextOverflow.ellipsis,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Icon(CIcons.chevronDown, size: 16, color: tokens.iconSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openAuthMenu(BuildContext context) async {
    if (_isAuthMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAuthMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAuthType>(
        context: context,
        position: position,
        props: CMenuProps(
          items: _authMenuEntries(),
          size: CMenuSize.sm,
          minWidth: 280,
          maxWidth: 280,
          onSelect: (value) {
            if (value is WorkspaceAuthType) {
              widget.onAuthTypeChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAuthMenuOpen = false);
    }
  }

  List<CMenuEntry> _authMenuEntries() {
    final entries = <CMenuEntry>[
      for (final type in _standardTypes) _authMenuItem(type),
      const CMenuDivider(),
      for (final type in _vendorTypes) _authMenuItem(type),
      const CMenuDivider(),
      _authMenuItem(WorkspaceAuthType.none),
    ];
    return entries;
  }

  CMenuItem _authMenuItem(WorkspaceAuthType type) {
    return CMenuItem(label: type.label, value: type);
  }

  Widget _apiKeyAddToRow(AppThemeTokens tokens) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            'Add to',
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.asideLeftMinWidth,
            ),
            child: Builder(
              builder: (context) => _buildApiKeyAddToTrigger(context, tokens),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildApiKeyAddToTrigger(BuildContext context, AppThemeTokens tokens) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openApiKeyAddToMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: double.infinity,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isApiKeyMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.apiKeyAddTo.label,
                  overflow: TextOverflow.ellipsis,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Icon(CIcons.chevronDown, size: 16, color: tokens.iconSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openApiKeyAddToMenu(BuildContext context) async {
    if (_isApiKeyMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isApiKeyMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceApiKeyAddTo>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo.header),
            _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo.queryParam),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceApiKeyAddTo) {
              widget.onApiKeyAddToChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isApiKeyMenuOpen = false);
    }
  }

  CMenuItem _apiKeyAddToMenuItem(WorkspaceApiKeyAddTo location) {
    return CMenuItem(label: location.label, value: location);
  }

  Widget _digestAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Api-dash auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-realm',
          label: 'Realm',
          value: widget.digestRealm,
          onChanged: widget.onDigestRealmChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-nonce',
          label: 'Nonce',
          value: widget.digestNonce,
          onChanged: widget.onDigestNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _digestAlgorithmRow(tokens),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-qop',
          label: 'Qop',
          value: widget.digestQop,
          onChanged: widget.onDigestQopChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-nonce-count',
          label: 'Nonce count',
          value: widget.digestNonceCount,
          onChanged: widget.onDigestNonceCountChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-client-nonce',
          label: 'Client nonce',
          value: widget.digestClientNonce,
          onChanged: widget.onDigestClientNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'digest-opaque',
          label: 'Opaque',
          value: widget.digestOpaque,
          onChanged: widget.onDigestOpaqueChanged,
        ),
      ],
    );
  }

  Widget _digestAlgorithmRow(AppThemeTokens tokens) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            'Algorithm',
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.asideLeftMinWidth,
            ),
            child: Builder(
              builder: (context) =>
                  _buildDigestAlgorithmTrigger(context, tokens),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDigestAlgorithmTrigger(
    BuildContext context,
    AppThemeTokens tokens,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openDigestAlgorithmMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: double.infinity,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isDigestAlgorithmMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.digestAlgorithm.label,
                  overflow: TextOverflow.ellipsis,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Icon(CIcons.chevronDown, size: 16, color: tokens.iconSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openDigestAlgorithmMenu(BuildContext context) async {
    if (_isDigestAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isDigestAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceDigestAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceDigestAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceDigestAlgorithm) {
              widget.onDigestAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isDigestAlgorithmMenuOpen = false);
    }
  }

  Widget _hawkAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Api-dash auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-user',
          label: 'user',
          value: widget.hawkUser,
          onChanged: widget.onHawkUserChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-nano',
          label: 'nano',
          value: widget.hawkNano,
          onChanged: widget.onHawkNanoChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-ext',
          label: 'ext',
          value: widget.hawkExt,
          onChanged: widget.onHawkExtChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-appdig',
          label: 'appdig',
          value: widget.hawkAppDig,
          onChanged: widget.onHawkAppDigChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'hawk-timestamp',
          label: 'Time stamp',
          value: widget.hawkTimestamp,
          onChanged: widget.onHawkTimestampChanged,
        ),
      ],
    );
  }

  Widget _hawkAlgorithmRow(AppThemeTokens tokens) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            'Algorithm',
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.asideLeftMinWidth,
            ),
            child: Builder(
              builder: (context) => _buildHawkAlgorithmTrigger(context, tokens),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHawkAlgorithmTrigger(
    BuildContext context,
    AppThemeTokens tokens,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => _openHawkAlgorithmMenu(context),
        hoverColor: tokens.layerHover01,
        child: Container(
          width: double.infinity,
          height: Spacing.v40px25remSpacing08,
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.v16px1remSpacing05,
          ),
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(
              color: _isHawkAlgorithmMenuOpen
                  ? tokens.borderInteractive
                  : tokens.borderSubtle01,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.hawkAlgorithm.label,
                  overflow: TextOverflow.ellipsis,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Icon(CIcons.chevronDown, size: 16, color: tokens.iconSecondary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openHawkAlgorithmMenu(BuildContext context) async {
    if (_isHawkAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isHawkAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceHawkAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceHawkAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceHawkAlgorithm) {
              widget.onHawkAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isHawkAlgorithmMenuOpen = false);
    }
  }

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

  Widget _oauth2DropdownRow({
    required AppThemeTokens tokens,
    required String label,
    required String value,
    required bool isOpen,
    required VoidCallback onTap,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            label,
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.asideLeftMinWidth,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                hoverColor: tokens.layerHover01,
                child: Container(
                  width: double.infinity,
                  height: Spacing.v40px25remSpacing08,
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.v16px1remSpacing05,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.field01,
                    border: Border.all(
                      color: isOpen
                          ? tokens.borderInteractive
                          : tokens.borderSubtle01,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          value,
                          overflow: TextOverflow.ellipsis,
                          style: TypeScale.bodyCompact01.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: Spacing.v8px05remSpacing03),
                      Icon(
                        CIcons.chevronDown,
                        size: 16,
                        color: tokens.iconSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _oauth2ToggleRow({
    required AppThemeTokens tokens,
    required String label,
    required bool value,
    required String description,
    required ValueChanged<bool> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
            ),
            CToggle(
              size: CToggleSize.sm,
              value: value,
              showStatusLabel: false,
              onToggle: onChanged,
            ),
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Text(
          description,
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
      ],
    );
  }

  Widget _oauth2AdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
          color: tokens.layer02,
          child: Row(
            children: [
              Icon(CIcons.information, size: 16, color: tokens.iconPrimary),
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Expanded(
                child: Text(
                  'Learn more about configuration',
                  style: TypeScale.caption01.copyWith(
                    color: tokens.linkPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth2-refresh-token-url',
          label: 'Refresh Token URL',
          value: widget.oauth2RefreshTokenUrl,
          hint: 'https://example.com/login/oauth/refresh_token',
          onChanged: widget.onOauth2RefreshTokenUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Auth Request',
          items: widget.oauth2AuthRequestParams,
          keyOptions: _oauth2AuthRequestKeyOptions,
          showSendIn: false,
          onAdd: () => widget.onOauth2AuthRequestParamsChanged([
            ...widget.oauth2AuthRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2AuthRequestParams];
            items[index] = item;
            widget.onOauth2AuthRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2AuthRequestParams]..removeAt(index);
            widget.onOauth2AuthRequestParamsChanged(items);
          },
          onKeyMenuOpen: (index, context) {
            _oauth2AuthRequestKeyMenuIndex = index;
            _openOauth2AuthRequestKeyMenu(context);
          },
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Token Request',
          items: widget.oauth2TokenRequestParams,
          showSendIn: true,
          onAdd: () => widget.onOauth2TokenRequestParamsChanged([
            ...widget.oauth2TokenRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2TokenRequestParams];
            items[index] = item;
            widget.onOauth2TokenRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2TokenRequestParams]..removeAt(index);
            widget.onOauth2TokenRequestParamsChanged(items);
          },
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _oauth2KeyValueTable(
          tokens: tokens,
          title: 'Refresh Request',
          items: widget.oauth2RefreshRequestParams,
          showSendIn: true,
          onAdd: () => widget.onOauth2RefreshRequestParamsChanged([
            ...widget.oauth2RefreshRequestParams,
            const WorkspaceKeyValue(key: '', value: ''),
          ]),
          onChanged: (index, item) {
            final items = [...widget.oauth2RefreshRequestParams];
            items[index] = item;
            widget.onOauth2RefreshRequestParamsChanged(items);
          },
          onRemove: (index) {
            final items = [...widget.oauth2RefreshRequestParams]
              ..removeAt(index);
            widget.onOauth2RefreshRequestParamsChanged(items);
          },
        ),
      ],
    );
  }

  Widget _oauth2KeyValueTable({
    required AppThemeTokens tokens,
    required String title,
    required List<WorkspaceKeyValue> items,
    required VoidCallback onAdd,
    required void Function(int index, WorkspaceKeyValue item) onChanged,
    required void Function(int index) onRemove,
    List<String>? keyOptions,
    bool showSendIn = false,
    void Function(int index, BuildContext context)? onKeyMenuOpen,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TypeScale.label01.copyWith(
                  color: tokens.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            CButton(
              label: 'Add row',
              size: CButtonSize.sm,
              kind: CButtonKind.ghost,
              icon: Icon(CIcons.add, size: 14, color: tokens.iconInteractive),
              onTap: onAdd,
            ),
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                'Key',
                style: TypeScale.caption01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Expanded(
              flex: 3,
              child: Text(
                'Value',
                style: TypeScale.caption01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
            if (showSendIn) ...[
              const SizedBox(width: Spacing.v8px05remSpacing03),
              Expanded(
                flex: 2,
                child: Text(
                  'Send In',
                  style: TypeScale.caption01.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        for (var index = 0; index < items.length; index++)
          _oauth2KeyValueRow(
            tokens: tokens,
            item: items[index],
            keyOptions: keyOptions,
            showSendIn: showSendIn,
            onChanged: (item) => onChanged(index, item),
            onRemove: () => onRemove(index),
            onKeyTap: keyOptions == null
                ? null
                : (context) {
                    onKeyMenuOpen?.call(index, context);
                  },
          ),
      ],
    );
  }

  Widget _oauth2KeyValueRow({
    required AppThemeTokens tokens,
    required WorkspaceKeyValue item,
    required ValueChanged<WorkspaceKeyValue> onChanged,
    required VoidCallback onRemove,
    List<String>? keyOptions,
    bool showSendIn = false,
    void Function(BuildContext context)? onKeyTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.v8px05remSpacing03),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: keyOptions == null
                ? _ControlledTextField(
                    initialValue: item.key,
                    semanticLabel: 'Key',
                    hint: 'Key',
                    onChanged: (value) => onChanged(item.copyWith(key: value)),
                  )
                : Builder(
                    builder: (context) => Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => onKeyTap?.call(context),
                        child: Container(
                          height: Spacing.v40px25remSpacing08,
                          padding: const EdgeInsets.symmetric(
                            horizontal: Spacing.v16px1remSpacing05,
                          ),
                          decoration: BoxDecoration(
                            color: tokens.field01,
                            border: Border.all(color: tokens.borderSubtle01),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.key.isEmpty ? 'Key' : item.key,
                                  overflow: TextOverflow.ellipsis,
                                  style: TypeScale.bodyCompact01.copyWith(
                                    color: item.key.isEmpty
                                        ? tokens.textPlaceholder
                                        : tokens.textPrimary,
                                  ),
                                ),
                              ),
                              Icon(
                                CIcons.chevronDown,
                                size: 16,
                                color: tokens.iconSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: Spacing.v8px05remSpacing03),
          Expanded(
            flex: 3,
            child: _ControlledTextField(
              initialValue: item.value,
              semanticLabel: 'Value',
              hint: 'Value',
              onChanged: (value) => onChanged(item.copyWith(value: value)),
            ),
          ),
          if (showSendIn) ...[
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Expanded(
              flex: 2,
              child: _ControlledTextField(
                initialValue: item.sendIn ?? '',
                semanticLabel: 'Send In',
                hint: 'Send In',
                onChanged: (value) => onChanged(item.copyWith(sendIn: value)),
              ),
            ),
          ],
          const SizedBox(width: Spacing.v8px05remSpacing03),
          SizedBox(
            width: 14,
            height: 14,
            child: InkWell(
              onTap: onRemove,
              child: Icon(CIcons.close, size: 14, color: tokens.iconSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openOauth2TokenMenu(BuildContext context) async {
    if (_isOauth2TokenMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2TokenMenuOpen = true);
    try {
      await CMenu.showAtPosition<String>(
        context: context,
        position: position,
        props: CMenuProps(
          items: const [
            CMenuItem(label: 'Available Tokens', value: 'Available Tokens'),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (_) {},
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2TokenMenuOpen = false);
    }
  }

  Future<void> _openOauth2GrantTypeMenu(BuildContext context) async {
    if (_isOauth2GrantTypeMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2GrantTypeMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth2GrantType>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final type in WorkspaceOAuth2GrantType.values)
              CMenuItem(label: type.label, value: type),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth2GrantType) {
              widget.onOauth2GrantTypeChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2GrantTypeMenuOpen = false);
    }
  }

  Future<void> _openOauth2ClientAuthenticationMenu(BuildContext context) async {
    if (_isOauth2ClientAuthenticationMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2ClientAuthenticationMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth2ClientAuthentication>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final type in WorkspaceOAuth2ClientAuthentication.values)
              CMenuItem(label: type.label, value: type),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth2ClientAuthentication) {
              widget.onOauth2ClientAuthenticationChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isOauth2ClientAuthenticationMenuOpen = false);
      }
    }
  }

  Future<void> _openOauth2AuthRequestKeyMenu(BuildContext context) async {
    if (_isOauth2AuthRequestKeyMenuOpen) return;
    final index = _oauth2AuthRequestKeyMenuIndex;
    if (index < 0 || index >= widget.oauth2AuthRequestParams.length) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth2AuthRequestKeyMenuOpen = true);
    try {
      await CMenu.showAtPosition<String>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final key in _oauth2AuthRequestKeyOptions)
              CMenuItem(label: key, value: key),
          ],
          size: CMenuSize.sm,
          searchable: true,
          searchLabel: 'Search keys',
          searchPlaceholder: 'Search...',
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is String) {
              final items = [...widget.oauth2AuthRequestParams];
              if (index < items.length) {
                items[index] = items[index].copyWith(key: value);
                widget.onOauth2AuthRequestParamsChanged(items);
              }
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth2AuthRequestKeyMenuOpen = false);
    }
  }

  Widget _oauth1AdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-callback-url',
          label: 'Callback URL',
          value: widget.oauth1CallbackUrl,
          onChanged: widget.onOauth1CallbackUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-verifier',
          label: 'Verifier',
          value: widget.oauth1Verifier,
          onChanged: widget.onOauth1VerifierChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-timestamp',
          label: 'Timestamp',
          value: widget.oauth1Timestamp,
          onChanged: widget.onOauth1TimestampChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-nonce',
          label: 'Nonce',
          value: widget.oauth1Nonce,
          onChanged: widget.onOauth1NonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-version',
          label: 'Version',
          value: widget.oauth1Version,
          onChanged: widget.onOauth1VersionChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'oauth1-realm',
          label: 'Realm',
          value: widget.oauth1Realm,
          hint: 'testrealm@example.com',
          onChanged: widget.onOauth1RealmChanged,
        ),
      ],
    );
  }

  Future<void> _openOauth1SignatureMethodMenu(BuildContext context) async {
    if (_isOauth1SignatureMethodMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isOauth1SignatureMethodMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceOAuth1SignatureMethod>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final method in WorkspaceOAuth1SignatureMethod.values)
              CMenuItem(label: method.label, value: method),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceOAuth1SignatureMethod) {
              widget.onOauth1SignatureMethodChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isOauth1SignatureMethodMenuOpen = false);
    }
  }

  Widget _akamaiAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-nonce',
          label: 'Nonce',
          value: widget.akamaiNonce,
          onChanged: widget.onAkamaiNonceChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-timestamp',
          label: 'Timestamp',
          value: widget.akamaiTimestamp,
          onChanged: widget.onAkamaiTimestampChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-base-url',
          label: 'Base URL',
          value: widget.akamaiBaseUrl,
          onChanged: widget.onAkamaiBaseUrlChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'akamai-headers-to-sign',
          label: 'Headers to Sign',
          value: widget.akamaiHeadersToSign,
          onChanged: widget.onAkamaiHeadersToSignChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 88,
              child: Text(
                'Max Body Size',
                style: TypeScale.label01.copyWith(color: tokens.textSecondary),
              ),
            ),
            const SizedBox(width: Spacing.v8px05remSpacing03),
            Flexible(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: Breakpoint.asideLeftMinWidth,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _ControlledTextField(
                        key: ValueKey(
                          'akamai-max-body-size-${widget.akamaiMaxBodySize}',
                        ),
                        initialValue: widget.akamaiMaxBodySize,
                        semanticLabel: 'Max Body Size',
                        hint: 'Max Body Size',
                        onChanged: widget.onAkamaiMaxBodySizeChanged,
                      ),
                    ),
                    const SizedBox(width: Spacing.v8px05remSpacing03),
                    Text(
                      'bytes',
                      style: TypeScale.bodyCompact01.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _awsAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'aws-region',
          label: 'AWS Region',
          value: widget.awsRegion,
          hint: 'e.g. us-east-1',
          onChanged: widget.onAwsRegionChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'aws-service-name',
          label: 'Service Name',
          value: widget.awsServiceName,
          hint: 'e.g. s3',
          onChanged: widget.onAwsServiceNameChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'aws-session-token',
          label: 'Session Token',
          value: widget.awsSessionToken,
          onChanged: widget.onAwsSessionTokenChanged,
        ),
      ],
    );
  }

  Future<void> _openAwsSignatureSourceMenu(BuildContext context) async {
    if (_isAwsSignatureSourceMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAwsSignatureSourceMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAwsSignatureSource>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final source in WorkspaceAwsSignatureSource.values)
              CMenuItem(label: source.label, value: source),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceAwsSignatureSource) {
              widget.onAwsSignatureSourceChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAwsSignatureSourceMenuOpen = false);
    }
  }

  Widget _ntlmAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'ntlm-domain',
          label: 'Domain',
          value: widget.ntlmDomain,
          hint: 'e.g. example.com',
          onChanged: widget.onNtlmDomainChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'ntlm-workstation',
          label: 'Workstation',
          value: widget.ntlmWorkstation,
          hint: 'e.g. John-PC',
          onChanged: widget.onNtlmWorkstationChanged,
        ),
      ],
    );
  }

  Widget _asapOptionalContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'asap-subject',
          label: 'Subject',
          value: widget.asapSubject,
          onChanged: widget.onAsapSubjectChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Text(
          'Additional claims',
          style: TypeScale.label01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Container(
          height: 96,
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(color: tokens.borderSubtle01),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: TextEditingController(
                    text: widget.asapAdditionalClaims,
                  ),
                  maxLines: 4,
                  onChanged: widget.onAsapAdditionalClaimsChanged,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '{}',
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
              Padding(
                padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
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
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'asap-expiry',
          label: 'Expiry',
          value: widget.asapExpiry,
          hint: 'e.g. 3600, default: 1h',
          onChanged: widget.onAsapExpiryChanged,
        ),
      ],
    );
  }

  Future<void> _openAsapAlgorithmMenu(BuildContext context) async {
    if (_isAsapAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isAsapAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceAsapAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceAsapAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceAsapAlgorithm) {
              widget.onAsapAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isAsapAlgorithmMenuOpen = false);
    }
  }

  Widget _jwtAdvancedContent(AppThemeTokens tokens) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Postman auto-generates default values for some of these fields '
          'unless a value is specified.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        _credentialFieldRow(
          tokens: tokens,
          keyPrefix: 'jwt-request-header-prefix',
          label: 'Request header prefix',
          value: widget.jwtRequestHeaderPrefix,
          onChanged: widget.onJwtRequestHeaderPrefixChanged,
        ),
        const SizedBox(height: Spacing.v16px1remSpacing05),
        Text(
          'JWT headers',
          style: TypeScale.label01.copyWith(color: tokens.textSecondary),
        ),
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Container(
          height: 96,
          decoration: BoxDecoration(
            color: tokens.field01,
            border: Border.all(color: tokens.borderSubtle01),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  controller: TextEditingController(text: widget.jwtHeaders),
                  maxLines: 4,
                  onChanged: widget.onJwtHeadersChanged,
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: '{}',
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
              Padding(
                padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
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
        const SizedBox(height: Spacing.v8px05remSpacing03),
        Text(
          'Headers specific to the algorithm are added automatically.',
          style: TypeScale.caption01.copyWith(color: tokens.textSecondary),
        ),
      ],
    );
  }

  Future<void> _openJwtAlgorithmMenu(BuildContext context) async {
    if (_isJwtAlgorithmMenuOpen) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    setState(() => _isJwtAlgorithmMenuOpen = true);
    try {
      await CMenu.showAtPosition<WorkspaceJwtAlgorithm>(
        context: context,
        position: position,
        props: CMenuProps(
          items: [
            for (final algorithm in WorkspaceJwtAlgorithm.values)
              CMenuItem(label: algorithm.label, value: algorithm),
          ],
          size: CMenuSize.sm,
          minWidth: Breakpoint.asideLeftMinWidth,
          maxWidth: Breakpoint.asideLeftMinWidth,
          onSelect: (value) {
            if (value is WorkspaceJwtAlgorithm) {
              widget.onJwtAlgorithmChanged(value);
            }
          },
        ),
      );
    } finally {
      if (mounted) setState(() => _isJwtAlgorithmMenuOpen = false);
    }
  }

  Widget _credentialFieldRow({
    required AppThemeTokens tokens,
    required String keyPrefix,
    required String label,
    required String value,
    required ValueChanged<String> onChanged,
    String? hint,
    bool obscureText = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 88,
          child: Text(
            label,
            style: TypeScale.label01.copyWith(color: tokens.textSecondary),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: Breakpoint.asideLeftMinWidth,
            ),
            child: _ControlledTextField(
              key: ValueKey('$keyPrefix-${label.toLowerCase()}-$value'),
              initialValue: value,
              semanticLabel: label,
              hint: hint ?? label,
              obscureText: obscureText,
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}

class _BodyTab extends StatefulWidget {
  const _BodyTab({
    required this.bodyType,
    required this.body,
    required this.onBodyTypeChanged,
    required this.onBodyChanged,
  });

  final WorkspaceBodyType bodyType;
  final String body;
  final ValueChanged<WorkspaceBodyType> onBodyTypeChanged;
  final ValueChanged<String> onBodyChanged;

  @override
  State<_BodyTab> createState() => _BodyTabState();
}

class _BodyTabState extends State<_BodyTab> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.body);
  }

  @override
  void didUpdateWidget(covariant _BodyTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.body != _controller.text && widget.body != oldWidget.body) {
      _controller.text = widget.body;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final isJson = widget.bodyType == WorkspaceBodyType.json;

    return Padding(
      padding: const EdgeInsets.all(Spacing.v12px075remSpacing04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CContentSwitcher(
            props: CContentSwitcherProps(
              size: CContentSwitcherSize.sm,
              expand: false,
              initialIndex: isJson ? 1 : 0,
              options: const [
                CContentSwitcherOption(label: 'none'),
                CContentSwitcherOption(label: 'raw (JSON)'),
              ],
              onSelectionChanged: (index) => widget.onBodyTypeChanged(
                index == 1 ? WorkspaceBodyType.json : WorkspaceBodyType.none,
              ),
            ),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(Spacing.v8px05remSpacing03),
              decoration: BoxDecoration(
                color: tokens.field01,
                border: Border.all(color: tokens.borderSubtle01),
              ),
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                enabled: isJson,
                style: TypeScale.bodyCompact01.copyWith(
                  color: tokens.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: 'Request body (JSON)',
                  hintStyle: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPlaceholder,
                  ),
                  border: InputBorder.none,
                ),
                onChanged: widget.onBodyChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KeyValueTab extends StatelessWidget {
  const _KeyValueTab({
    required this.title,
    required this.items,
    required this.onAdd,
    required this.onChanged,
    required this.onRemove,
  });

  final String title;
  final List<WorkspaceKeyValue> items;
  final VoidCallback onAdd;
  final void Function(int index, WorkspaceKeyValue item) onChanged;
  final void Function(int index) onRemove;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: const EdgeInsets.all(Spacing.v12px075remSpacing04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TypeScale.label01.copyWith(
                    color: tokens.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              CButton(
                label: 'Add row',
                size: CButtonSize.sm,
                kind: CButtonKind.ghost,
                icon: Icon(CIcons.add, size: 14, color: tokens.iconInteractive),
                onTap: onAdd,
              ),
            ],
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (context, index) =>
                  Divider(height: 1, color: tokens.borderSubtle00),
              itemBuilder: (context, index) => _KeyValueRow(
                key: ValueKey('$index-${items[index].key}'),
                item: items[index],
                onChanged: (item) => onChanged(index, item),
                onRemove: () => onRemove(index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlledTextField extends StatefulWidget {
  const _ControlledTextField({
    super.key,
    required this.initialValue,
    required this.semanticLabel,
    required this.hint,
    required this.onChanged,
    this.obscureText = false,
  });

  final String initialValue;
  final String semanticLabel;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool obscureText;

  @override
  State<_ControlledTextField> createState() => _ControlledTextFieldState();
}

class _ControlledTextFieldState extends State<_ControlledTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CTextField(
      controller: _controller,
      semanticLabel: widget.semanticLabel,
      hint: widget.hint,
      obscureText: widget.obscureText,
      onChanged: widget.onChanged,
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({
    super.key,
    required this.item,
    required this.onChanged,
    required this.onRemove,
  });

  final WorkspaceKeyValue item;
  final ValueChanged<WorkspaceKeyValue> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Row(
      children: [
        CCheckbox(
          value: item.enabled,
          onChange: (value) => onChanged(item.copyWith(enabled: value)),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 2,
          child: _ControlledTextField(
            initialValue: item.key,
            semanticLabel: 'Key',
            hint: 'Key',
            onChanged: (value) => onChanged(item.copyWith(key: value)),
          ),
        ),
        const SizedBox(width: Spacing.v8px05remSpacing03),
        Expanded(
          flex: 3,
          child: _ControlledTextField(
            initialValue: item.value,
            semanticLabel: 'Value',
            hint: 'Value',
            onChanged: (value) => onChanged(item.copyWith(value: value)),
          ),
        ),
        WorkSpaceTooltipLabel(
          label: 'Remove row',
          child: SizedBox(
            width: 14,
            height: 14,
            child: InkWell(
              onTap: onRemove,
              child: Icon(CIcons.close, size: 14, color: tokens.iconSecondary),
            ),
          ),
        ),
      ],
    );
  }
}

class _SettingsTab extends StatefulWidget {
  const _SettingsTab();

  @override
  State<_SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<_SettingsTab> {
  bool _followRedirects = true;
  bool _verifySsl = true;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.v16px1remSpacing05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Request settings',
            style: TypeScale.heading03.copyWith(color: tokens.textPrimary),
          ),
          const SizedBox(height: Spacing.v16px1remSpacing05),
          _ToggleSetting(
            label: 'Follow HTTP redirects',
            value: _followRedirects,
            onToggle: (value) => setState(() => _followRedirects = value),
          ),
          _ToggleSetting(
            label: 'Enable SSL certificate verification',
            value: _verifySsl,
            onToggle: (value) => setState(() => _verifySsl = value),
          ),
          const SizedBox(height: Spacing.v8px05remSpacing03),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Request timeout',
                  style: TypeScale.bodyCompact01.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
              Text(
                '30000 ms',
                style: TypeScale.bodyCompact01.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ToggleSetting extends StatelessWidget {
  const _ToggleSetting({
    required this.label,
    required this.value,
    required this.onToggle,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.v12px075remSpacing04),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TypeScale.bodyCompact01.copyWith(
                color: tokens.textPrimary,
              ),
            ),
          ),
          CToggle(
            size: CToggleSize.sm,
            showStatusLabel: false,
            value: value,
            onToggle: onToggle,
          ),
        ],
      ),
    );
  }
}
