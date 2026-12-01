import 'package:flutter/material.dart';

import '../../../core/carbon.dart' hide Theme;
import '../widgets/work_space_ai_shell.dart';
import '../widgets/work_space_collections_panel.dart';
import '../widgets/work_space_config_tabs.dart';
import '../widgets/work_space_header.dart';
import '../widgets/work_space_model.dart';
import '../widgets/work_space_panel_layout.dart';
import '../widgets/work_space_response_viewer.dart';
import '../widgets/work_space_status_bar.dart';
import '../widgets/work_space_tabs_bar.dart';
import '../widgets/work_space_url_bar.dart';

/// Full-width API workbench rendered when Workspace is selected in the shell.
class WorkSpace extends StatefulWidget {
  const WorkSpace({super.key});

  @override
  State<WorkSpace> createState() => _WorkSpaceState();
}

class _WorkSpaceState extends State<WorkSpace> {
  static const _port = 10534;

  late final List<WorkspaceRequest> _seedRequests;
  late List<WorkspaceRequest> _openTabs;
  late List<WorkspaceRequest> _history;
  late List<WorkspaceCollection> _collections;
  late final List<WorkspaceEnvironment> _environments;
  late final Map<String, WorkspaceResponse> _responses;

  int _activeTabIndex = 0;
  String? _selectedEnvironment;
  bool _isLoading = false;
  bool _isCollectionsVisible = true;
  bool _isResponseVisible = false;
  bool _isAiShellVisible = false;
  bool _isAiShellMaximized = false;

  WorkspaceRequest? get _activeRequest =>
      _openTabs.isNotEmpty && _activeTabIndex < _openTabs.length
      ? _openTabs[_activeTabIndex]
      : null;

  @override
  void initState() {
    super.initState();
    _seedRequests = workspaceSeedRequests();
    _openTabs = [_seedRequests.first];
    _history = [_seedRequests.first, workspaceVaultAuthRequest()];
    _collections = workspaceSeedCollections(_seedRequests);
    _environments = workspaceSeedEnvironments();
    _responses = {_seedRequests.first.id: workspaceSampleResponse()};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          WorkSpaceHeader(
            environment: _selectedEnvironment,
            environments: _environments.map((item) => item.name).toList(),
            onEnvironmentChanged: (environment) =>
                setState(() => _selectedEnvironment = environment),
            onBack: () => Navigator.of(context).maybePop(),
            collectionName: _collections.isNotEmpty
                ? _collections.first.name
                : 'Collections',
            requestName: _activeRequest?.name ?? 'Workbench',
          ),
          Expanded(child: _buildWorkspaceLayout(context)),
          WorkSpaceStatusBar(
            environment: _selectedEnvironment,
            port: _port,
            isCollectionsVisible: _isCollectionsVisible,
            onToggleCollections: _toggleCollections,
            isResponseVisible: _isResponseVisible,
            onToggleResponse: _toggleResponse,
            isAiShellVisible: _isAiShellVisible,
            onToggleAiShell: _toggleAiShell,
          ),
        ],
      ),
    );
  }

  Widget _buildWorkspaceLayout(BuildContext context) {
    final showCollections = _isCollectionsVisible && !_isAiShellMaximized;
    final showAiShell = _isAiShellVisible && !_isAiShellMaximized;

    return WorkspacePanelLayout(
      showCollections: showCollections,
      showAiShell: showAiShell,
      isAiShellMaximized: _isAiShellMaximized,
      collections: showCollections
          ? WorkSpaceCollectionsPanel(
              collections: _collections,
              environments: _environments,
              onOpenRequest: _openRequest,
              onAddRequest: _addNewTab,
              onEnvironmentSelected: _selectEnvironment,
            )
          : const SizedBox.shrink(),
      workbench: _isAiShellMaximized
          ? const SizedBox.shrink()
          : _buildWorkbench(context),
      aiShell: (showAiShell || _isAiShellMaximized)
          ? _buildAiShell()
          : const SizedBox.shrink(),
    );
  }

  Widget _buildAiShell() {
    return WorkSpaceAiShell(
      isMaximized: _isAiShellMaximized,
      onClose: _toggleAiShell,
      onToggleMaximize: () =>
          setState(() => _isAiShellMaximized = !_isAiShellMaximized),
    );
  }

  Widget _buildWorkbench(BuildContext context) {
    final request = _activeRequest;
    if (request == null) return const SizedBox.expand();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WorkSpaceTabsBar(
          requests: _openTabs,
          activeIndex: _activeTabIndex,
          onSelected: (index) => setState(() => _activeTabIndex = index),
          onClosed: _closeTab,
          onAdded: _addNewTab,
        ),
        WorkSpaceUrlBar(
          request: request,
          loading: _isLoading,
          onMethodChanged: (method) =>
              _updateActiveRequest(request.copyWith(method: method)),
          onUrlChanged: (url) =>
              _updateActiveRequest(request.copyWith(url: url)),
          onSend: _sendActiveRequest,
          onSave: _saveActiveRequest,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tokens = context.tokens;
              final configPanel = Container(
                decoration: BoxDecoration(
                  color: tokens.layer01,
                  border: Border(
                    bottom: BorderSide(color: tokens.borderSubtle01),
                  ),
                ),
                child: WorkSpaceConfigTabs(
                  request: request,
                  onQueryParamsChanged: (items) => _updateActiveRequest(
                    request.copyWith(queryParams: items),
                  ),
                  onHeadersChanged: (items) =>
                      _updateActiveRequest(request.copyWith(headers: items)),
                  onAuthTypeChanged: (type) =>
                      _updateActiveRequest(request.copyWith(authType: type)),
                  onBearerTokenChanged: (token) => _updateActiveRequest(
                    request.copyWith(bearerToken: token),
                  ),
                  onBasicUsernameChanged: (username) => _updateActiveRequest(
                    request.copyWith(basicUsername: username),
                  ),
                  onBasicPasswordChanged: (password) => _updateActiveRequest(
                    request.copyWith(basicPassword: password),
                  ),
                  onApiKeyNameChanged: (name) =>
                      _updateActiveRequest(request.copyWith(apiKeyName: name)),
                  onApiKeyValueChanged: (value) => _updateActiveRequest(
                    request.copyWith(apiKeyValue: value),
                  ),
                  onApiKeyAddToChanged: (location) => _updateActiveRequest(
                    request.copyWith(apiKeyAddTo: location),
                  ),
                  onDigestUsernameChanged: (username) => _updateActiveRequest(
                    request.copyWith(digestUsername: username),
                  ),
                  onDigestPasswordChanged: (password) => _updateActiveRequest(
                    request.copyWith(digestPassword: password),
                  ),
                  onDigestRealmChanged: (realm) => _updateActiveRequest(
                    request.copyWith(digestRealm: realm),
                  ),
                  onDigestNonceChanged: (nonce) => _updateActiveRequest(
                    request.copyWith(digestNonce: nonce),
                  ),
                  onDigestAlgorithmChanged: (algorithm) => _updateActiveRequest(
                    request.copyWith(digestAlgorithm: algorithm),
                  ),
                  onDigestQopChanged: (qop) =>
                      _updateActiveRequest(request.copyWith(digestQop: qop)),
                  onDigestNonceCountChanged: (count) => _updateActiveRequest(
                    request.copyWith(digestNonceCount: count),
                  ),
                  onDigestClientNonceChanged: (nonce) => _updateActiveRequest(
                    request.copyWith(digestClientNonce: nonce),
                  ),
                  onDigestOpaqueChanged: (opaque) => _updateActiveRequest(
                    request.copyWith(digestOpaque: opaque),
                  ),
                  onHawkAuthIdChanged: (id) =>
                      _updateActiveRequest(request.copyWith(hawkAuthId: id)),
                  onHawkAuthKeyChanged: (key) =>
                      _updateActiveRequest(request.copyWith(hawkAuthKey: key)),
                  onHawkAlgorithmChanged: (algorithm) => _updateActiveRequest(
                    request.copyWith(hawkAlgorithm: algorithm),
                  ),
                  onHawkUserChanged: (user) =>
                      _updateActiveRequest(request.copyWith(hawkUser: user)),
                  onHawkNanoChanged: (nano) =>
                      _updateActiveRequest(request.copyWith(hawkNano: nano)),
                  onHawkExtChanged: (ext) =>
                      _updateActiveRequest(request.copyWith(hawkExt: ext)),
                  onHawkAppDigChanged: (appDig) => _updateActiveRequest(
                    request.copyWith(hawkAppDig: appDig),
                  ),
                  onHawkTimestampChanged: (timestamp) => _updateActiveRequest(
                    request.copyWith(hawkTimestamp: timestamp),
                  ),
                  onHawkIncludePayloadHashChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(hawkIncludePayloadHash: value),
                      ),
                  onOauth2CurrentTokenChanged: (token) => _updateActiveRequest(
                    request.copyWith(oauth2CurrentToken: token),
                  ),
                  onOauth2HeaderPrefixChanged: (prefix) => _updateActiveRequest(
                    request.copyWith(oauth2HeaderPrefix: prefix),
                  ),
                  onOauth2AutoRefreshTokenChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(oauth2AutoRefreshToken: value),
                      ),
                  onOauth2ShareTokenChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth2ShareToken: value),
                  ),
                  onOauth2TokenNameChanged: (name) => _updateActiveRequest(
                    request.copyWith(oauth2TokenName: name),
                  ),
                  onOauth2GrantTypeChanged: (type) => _updateActiveRequest(
                    request.copyWith(oauth2GrantType: type),
                  ),
                  onOauth2CallbackUrlChanged: (url) => _updateActiveRequest(
                    request.copyWith(oauth2CallbackUrl: url),
                  ),
                  onOauth2AuthUrlChanged: (url) => _updateActiveRequest(
                    request.copyWith(oauth2AuthUrl: url),
                  ),
                  onOauth2AccessTokenUrlChanged: (url) => _updateActiveRequest(
                    request.copyWith(oauth2AccessTokenUrl: url),
                  ),
                  onOauth2ClientIdChanged: (id) => _updateActiveRequest(
                    request.copyWith(oauth2ClientId: id),
                  ),
                  onOauth2ClientSecretChanged: (secret) => _updateActiveRequest(
                    request.copyWith(oauth2ClientSecret: secret),
                  ),
                  onOauth2ScopeChanged: (scope) => _updateActiveRequest(
                    request.copyWith(oauth2Scope: scope),
                  ),
                  onOauth2StateChanged: (state) => _updateActiveRequest(
                    request.copyWith(oauth2State: state),
                  ),
                  onOauth2ClientAuthenticationChanged: (type) =>
                      _updateActiveRequest(
                        request.copyWith(oauth2ClientAuthentication: type),
                      ),
                  onOauth2RefreshTokenUrlChanged: (url) => _updateActiveRequest(
                    request.copyWith(oauth2RefreshTokenUrl: url),
                  ),
                  onOauth2AuthRequestParamsChanged: (items) =>
                      _updateActiveRequest(
                        request.copyWith(oauth2AuthRequestParams: items),
                      ),
                  onOauth2TokenRequestParamsChanged: (items) =>
                      _updateActiveRequest(
                        request.copyWith(oauth2TokenRequestParams: items),
                      ),
                  onOauth2RefreshRequestParamsChanged: (items) =>
                      _updateActiveRequest(
                        request.copyWith(oauth2RefreshRequestParams: items),
                      ),
                  onOauth1SignatureMethodChanged: (method) =>
                      _updateActiveRequest(
                        request.copyWith(oauth1SignatureMethod: method),
                      ),
                  onOauth1ConsumerKeyChanged: (key) => _updateActiveRequest(
                    request.copyWith(oauth1ConsumerKey: key),
                  ),
                  onOauth1ConsumerSecretChanged: (secret) =>
                      _updateActiveRequest(
                        request.copyWith(oauth1ConsumerSecret: secret),
                      ),
                  onOauth1AccessTokenChanged: (token) => _updateActiveRequest(
                    request.copyWith(oauth1AccessToken: token),
                  ),
                  onOauth1TokenSecretChanged: (secret) => _updateActiveRequest(
                    request.copyWith(oauth1TokenSecret: secret),
                  ),
                  onOauth1CallbackUrlChanged: (url) => _updateActiveRequest(
                    request.copyWith(oauth1CallbackUrl: url),
                  ),
                  onOauth1VerifierChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth1Verifier: value),
                  ),
                  onOauth1TimestampChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth1Timestamp: value),
                  ),
                  onOauth1NonceChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth1Nonce: value),
                  ),
                  onOauth1VersionChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth1Version: value),
                  ),
                  onOauth1RealmChanged: (value) => _updateActiveRequest(
                    request.copyWith(oauth1Realm: value),
                  ),
                  onOauth1IncludeBodyHashChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(oauth1IncludeBodyHash: value),
                      ),
                  onAkamaiAccessTokenChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiAccessToken: value),
                  ),
                  onAkamaiClientTokenChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiClientToken: value),
                  ),
                  onAkamaiClientSecretChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiClientSecret: value),
                  ),
                  onAkamaiNonceChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiNonce: value),
                  ),
                  onAkamaiTimestampChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiTimestamp: value),
                  ),
                  onAkamaiBaseUrlChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiBaseUrl: value),
                  ),
                  onAkamaiHeadersToSignChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiHeadersToSign: value),
                  ),
                  onAkamaiMaxBodySizeChanged: (value) => _updateActiveRequest(
                    request.copyWith(akamaiMaxBodySize: value),
                  ),
                  onAwsSignatureSourceChanged: (source) => _updateActiveRequest(
                    request.copyWith(awsSignatureSource: source),
                  ),
                  onAwsAccessKeyChanged: (key) =>
                      _updateActiveRequest(request.copyWith(awsAccessKey: key)),
                  onAwsSecretKeyChanged: (key) =>
                      _updateActiveRequest(request.copyWith(awsSecretKey: key)),
                  onAwsRegionChanged: (value) =>
                      _updateActiveRequest(request.copyWith(awsRegion: value)),
                  onAwsServiceNameChanged: (value) => _updateActiveRequest(
                    request.copyWith(awsServiceName: value),
                  ),
                  onAwsSessionTokenChanged: (value) => _updateActiveRequest(
                    request.copyWith(awsSessionToken: value),
                  ),
                  onNtlmUsernameChanged: (value) => _updateActiveRequest(
                    request.copyWith(ntlmUsername: value),
                  ),
                  onNtlmPasswordChanged: (value) => _updateActiveRequest(
                    request.copyWith(ntlmPassword: value),
                  ),
                  onNtlmDomainChanged: (value) =>
                      _updateActiveRequest(request.copyWith(ntlmDomain: value)),
                  onNtlmWorkstationChanged: (value) => _updateActiveRequest(
                    request.copyWith(ntlmWorkstation: value),
                  ),
                  onAsapAlgorithmChanged: (algorithm) => _updateActiveRequest(
                    request.copyWith(asapAlgorithm: algorithm),
                  ),
                  onAsapIssuerChanged: (value) =>
                      _updateActiveRequest(request.copyWith(asapIssuer: value)),
                  onAsapAudienceChanged: (value) => _updateActiveRequest(
                    request.copyWith(asapAudience: value),
                  ),
                  onAsapKeyIdChanged: (value) =>
                      _updateActiveRequest(request.copyWith(asapKeyId: value)),
                  onAsapPrivateKeyChanged: (value) => _updateActiveRequest(
                    request.copyWith(asapPrivateKey: value),
                  ),
                  onAsapSubjectChanged: (value) => _updateActiveRequest(
                    request.copyWith(asapSubject: value),
                  ),
                  onAsapAdditionalClaimsChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(asapAdditionalClaims: value),
                      ),
                  onAsapExpiryChanged: (value) =>
                      _updateActiveRequest(request.copyWith(asapExpiry: value)),
                  onJwtAlgorithmChanged: (algorithm) => _updateActiveRequest(
                    request.copyWith(jwtAlgorithm: algorithm),
                  ),
                  onJwtSecretChanged: (value) =>
                      _updateActiveRequest(request.copyWith(jwtSecret: value)),
                  onJwtSecretBase64EncodedChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(jwtSecretBase64Encoded: value),
                      ),
                  onJwtPayloadChanged: (value) =>
                      _updateActiveRequest(request.copyWith(jwtPayload: value)),
                  onJwtRequestHeaderPrefixChanged: (value) =>
                      _updateActiveRequest(
                        request.copyWith(jwtRequestHeaderPrefix: value),
                      ),
                  onJwtHeadersChanged: (value) =>
                      _updateActiveRequest(request.copyWith(jwtHeaders: value)),
                  onBodyTypeChanged: (type) =>
                      _updateActiveRequest(request.copyWith(bodyType: type)),
                  onBodyChanged: (body) =>
                      _updateActiveRequest(request.copyWith(rawBody: body)),
                ),
              );

              if (!_isResponseVisible) return configPanel;

              return Stack(
                fit: StackFit.expand,
                children: [
                  configPanel,
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: constraints.maxHeight * 0.5,
                    child: Container(
                      decoration: BoxDecoration(color: tokens.layer01),
                      child: WorkSpaceResponseViewer(
                        response: _responses[request.id],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  void _selectEnvironment(String environment) {
    setState(() => _selectedEnvironment = environment);
  }

  void _toggleCollections() {
    setState(() => _isCollectionsVisible = !_isCollectionsVisible);
  }

  void _toggleResponse() {
    setState(() => _isResponseVisible = !_isResponseVisible);
  }

  void _toggleAiShell() {
    setState(() {
      _isAiShellVisible = !_isAiShellVisible;
      if (!_isAiShellVisible) _isAiShellMaximized = false;
    });
  }

  void _openRequest(WorkspaceRequest request) {
    setState(() {
      final existingIndex = _openTabs.indexWhere(
        (item) => item.id == request.id,
      );
      if (existingIndex == -1) {
        _openTabs.add(request);
        _activeTabIndex = _openTabs.length - 1;
      } else {
        _activeTabIndex = existingIndex;
      }
    });
  }

  void _addNewTab() {
    final request = WorkspaceRequest(
      id: 'req-${DateTime.now().microsecondsSinceEpoch}',
      name: 'Untitled Request',
      method: 'GET',
      url: 'https://api.example.com/v1',
    );

    setState(() {
      _openTabs.add(request);
      _activeTabIndex = _openTabs.length - 1;
    });
  }

  void _closeTab(int index) {
    if (index < 0 || index >= _openTabs.length) return;

    setState(() {
      final removed = _openTabs.removeAt(index);
      _responses.remove(removed.id);
      if (_openTabs.isEmpty) {
        final replacement = WorkspaceRequest(
          id: 'req-${DateTime.now().microsecondsSinceEpoch}',
          name: 'Untitled Request',
          method: 'GET',
          url: 'https://api.example.com/v1',
        );
        _openTabs.add(replacement);
        _activeTabIndex = 0;
      } else if (_activeTabIndex >= _openTabs.length) {
        _activeTabIndex = _openTabs.length - 1;
      } else if (_activeTabIndex > index) {
        _activeTabIndex -= 1;
      }
    });
  }

  void _updateActiveRequest(WorkspaceRequest request) {
    setState(() {
      _openTabs = _replaceRequest(_openTabs, request);
      _history = _replaceRequest(_history, request);
      _collections = [
        for (final collection in _collections)
          WorkspaceCollection(
            name: collection.name,
            requests: _replaceRequest(collection.requests, request),
          ),
      ];
    });
  }

  List<WorkspaceRequest> _replaceRequest(
    List<WorkspaceRequest> items,
    WorkspaceRequest request,
  ) {
    final index = items.indexWhere((item) => item.id == request.id);
    if (index == -1) return items;
    return [...items.sublist(0, index), request, ...items.sublist(index + 1)];
  }

  Future<void> _sendActiveRequest() async {
    final request = _activeRequest;
    if (request == null || _isLoading) return;

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;

    setState(() {
      _responses[request.id] = workspaceSampleResponse();
      if (_history.isEmpty ||
          _history.first.url != request.url ||
          _history.first.method != request.method) {
        _history.insert(
          0,
          request.copyWith(id: 'hist-${DateTime.now().microsecondsSinceEpoch}'),
        );
      }
      _isLoading = false;
    });
  }

  void _saveActiveRequest() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Request saved to workspace'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}
