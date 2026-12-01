import 'package:apidash/core/carbon.dart';
import 'package:apidash/features/workspace/screen/work_space.dart';
import 'package:apidash/features/workspace/widgets/work_space_config_tabs.dart';
import 'package:apidash/features/workspace/widgets/work_space_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('auth type uses CMenu with divider-only groups', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: WorkSpace())),
    );

    await tester.tap(find.text('Authorization'));
    await tester.pump();
    await tester.tap(find.text('Akamai EdgeGrid'));
    await tester.pumpAndSettle();

    expect(find.byType(CMenu), findsOneWidget);
    final menu = tester.widget<CMenu>(find.byType(CMenu));
    expect(
      menu.props.items.whereType<CMenuItem>(),
      everyElement((item) => item.icon == null),
    );
    expect(menu.props.items.whereType<CMenuDivider>().length, 2);
    expect(find.text('Standard Types'), findsNothing);
    expect(find.text('Specific/Vendor Types'), findsNothing);
    expect(find.text('Other'), findsNothing);
    expect(find.text('OAuth 2.0'), findsOneWidget);
    expect(find.text('AWS Signature'), findsOneWidget);
    expect(find.text('No Auth'), findsOneWidget);

    await tester.tap(find.text('No Auth'));
    await tester.pumpAndSettle();

    expect(find.byType(CMenu), findsNothing);
    expect(find.text('No Auth'), findsNWidgets(2));
    expect(
      find.text('This request does not use any authorization.'),
      findsOneWidget,
    );
    expect(
      find.ancestor(
        of: find.text('No Auth').last,
        matching: find.byType(Center),
      ),
      findsWidgets,
    );
  });

  testWidgets('basic auth shows left-aligned username and password fields', (
    tester,
  ) async {
    final usernames = <String>[];
    final passwords = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkSpaceConfigTabs(
            request: workspaceSeedRequests().first.copyWith(
              authType: WorkspaceAuthType.basicAuth,
              basicUsername: 'user-1',
              basicPassword: 'pass-1',
            ),
            onQueryParamsChanged: (_) {},
            onHeadersChanged: (_) {},
            onAuthTypeChanged: (_) {},
            onBearerTokenChanged: (_) {},
            onBasicUsernameChanged: usernames.add,
            onBasicPasswordChanged: passwords.add,
            onApiKeyNameChanged: (_) {},
            onApiKeyValueChanged: (_) {},
            onApiKeyAddToChanged: (_) {},
            onDigestUsernameChanged: (_) {},
            onDigestPasswordChanged: (_) {},
            onDigestRealmChanged: (_) {},
            onDigestNonceChanged: (_) {},
            onDigestAlgorithmChanged: (_) {},
            onDigestQopChanged: (_) {},
            onDigestNonceCountChanged: (_) {},
            onDigestClientNonceChanged: (_) {},
            onDigestOpaqueChanged: (_) {},
            onHawkAuthIdChanged: (_) {},
            onHawkAuthKeyChanged: (_) {},
            onHawkAlgorithmChanged: (_) {},
            onHawkUserChanged: (_) {},
            onHawkNanoChanged: (_) {},
            onHawkExtChanged: (_) {},
            onHawkAppDigChanged: (_) {},
            onHawkTimestampChanged: (_) {},
            onHawkIncludePayloadHashChanged: (_) {},
            onOauth2CurrentTokenChanged: (_) {},
            onOauth2HeaderPrefixChanged: (_) {},
            onOauth2AutoRefreshTokenChanged: (_) {},
            onOauth2ShareTokenChanged: (_) {},
            onOauth2TokenNameChanged: (_) {},
            onOauth2GrantTypeChanged: (_) {},
            onOauth2CallbackUrlChanged: (_) {},
            onOauth2AuthUrlChanged: (_) {},
            onOauth2AccessTokenUrlChanged: (_) {},
            onOauth2ClientIdChanged: (_) {},
            onOauth2ClientSecretChanged: (_) {},
            onOauth2ScopeChanged: (_) {},
            onOauth2StateChanged: (_) {},
            onOauth2ClientAuthenticationChanged: (_) {},
            onOauth2RefreshTokenUrlChanged: (_) {},
            onOauth2AuthRequestParamsChanged: (_) {},
            onOauth2TokenRequestParamsChanged: (_) {},
            onOauth2RefreshRequestParamsChanged: (_) {},
            onOauth1SignatureMethodChanged: (_) {},
            onOauth1ConsumerKeyChanged: (_) {},
            onOauth1ConsumerSecretChanged: (_) {},
            onOauth1AccessTokenChanged: (_) {},
            onOauth1TokenSecretChanged: (_) {},
            onOauth1CallbackUrlChanged: (_) {},
            onOauth1VerifierChanged: (_) {},
            onOauth1TimestampChanged: (_) {},
            onOauth1NonceChanged: (_) {},
            onOauth1VersionChanged: (_) {},
            onOauth1RealmChanged: (_) {},
            onOauth1IncludeBodyHashChanged: (_) {},
            onAkamaiAccessTokenChanged: (_) {},
            onAkamaiClientTokenChanged: (_) {},
            onAkamaiClientSecretChanged: (_) {},
            onAkamaiNonceChanged: (_) {},
            onAkamaiTimestampChanged: (_) {},
            onAkamaiBaseUrlChanged: (_) {},
            onAkamaiHeadersToSignChanged: (_) {},
            onAkamaiMaxBodySizeChanged: (_) {},
            onAwsSignatureSourceChanged: (_) {},
            onAwsAccessKeyChanged: (_) {},
            onAwsSecretKeyChanged: (_) {},
            onAwsRegionChanged: (_) {},
            onAwsServiceNameChanged: (_) {},
            onAwsSessionTokenChanged: (_) {},
            onNtlmUsernameChanged: (_) {},
            onNtlmPasswordChanged: (_) {},
            onNtlmDomainChanged: (_) {},
            onNtlmWorkstationChanged: (_) {},
            onAsapAlgorithmChanged: (_) {},
            onAsapIssuerChanged: (_) {},
            onAsapAudienceChanged: (_) {},
            onAsapKeyIdChanged: (_) {},
            onAsapPrivateKeyChanged: (_) {},
            onAsapSubjectChanged: (_) {},
            onAsapAdditionalClaimsChanged: (_) {},
            onAsapExpiryChanged: (_) {},
            onJwtAlgorithmChanged: (_) {},
            onJwtSecretChanged: (_) {},
            onJwtSecretBase64EncodedChanged: (_) {},
            onJwtPayloadChanged: (_) {},
            onJwtRequestHeaderPrefixChanged: (_) {},
            onJwtHeadersChanged: (_) {},
            onBodyTypeChanged: (_) {},
            onBodyChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Username'), findsNWidgets(2));
    expect(find.text('Password'), findsNWidgets(2));
    expect(find.byType(CTextField), findsNWidgets(2));
    expect(
      find.ancestor(
        of: find.text('Username').first,
        matching: find.byType(Center),
      ),
      findsNothing,
    );

    void expectLabelBesideField(String label) {
      final labelRect = tester.getRect(find.text(label).first);
      final fieldRect = tester.getRect(
        find.descendant(
          of: find.byWidgetPredicate(
            (widget) => widget is CTextField && widget.semanticLabel == label,
          ),
          matching: find.byType(TextField),
        ),
      );
      expect(labelRect.right, lessThan(fieldRect.left));
      expect((labelRect.center.dy - fieldRect.center.dy).abs(), lessThan(8));
      expect(fieldRect.width, lessThanOrEqualTo(Breakpoint.asideLeftMinWidth));
    }

    expectLabelBesideField('Username');
    expectLabelBesideField('Password');

    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (widget) =>
              widget is CTextField && widget.semanticLabel == 'Username',
        ),
        matching: find.byType(EditableText),
      ),
      'user-2',
    );
    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (widget) =>
              widget is CTextField && widget.semanticLabel == 'Password',
        ),
        matching: find.byType(EditableText),
      ),
      'pass-2',
    );

    expect(usernames, ['user-2']);
    expect(passwords, ['pass-2']);
  });

  testWidgets('api key shows key and value fields with add-to menu', (
    tester,
  ) async {
    final names = <String>[];
    final values = <String>[];
    final addTos = <WorkspaceApiKeyAddTo>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkSpaceConfigTabs(
            request: workspaceSeedRequests().first.copyWith(
              authType: WorkspaceAuthType.apiKey,
              apiKeyName: 'X-API-Key',
              apiKeyValue: 'secret-1',
              apiKeyAddTo: WorkspaceApiKeyAddTo.header,
            ),
            onQueryParamsChanged: (_) {},
            onHeadersChanged: (_) {},
            onAuthTypeChanged: (_) {},
            onBearerTokenChanged: (_) {},
            onBasicUsernameChanged: (_) {},
            onBasicPasswordChanged: (_) {},
            onApiKeyNameChanged: names.add,
            onApiKeyValueChanged: values.add,
            onApiKeyAddToChanged: addTos.add,
            onDigestUsernameChanged: (_) {},
            onDigestPasswordChanged: (_) {},
            onDigestRealmChanged: (_) {},
            onDigestNonceChanged: (_) {},
            onDigestAlgorithmChanged: (_) {},
            onDigestQopChanged: (_) {},
            onDigestNonceCountChanged: (_) {},
            onDigestClientNonceChanged: (_) {},
            onDigestOpaqueChanged: (_) {},
            onHawkAuthIdChanged: (_) {},
            onHawkAuthKeyChanged: (_) {},
            onHawkAlgorithmChanged: (_) {},
            onHawkUserChanged: (_) {},
            onHawkNanoChanged: (_) {},
            onHawkExtChanged: (_) {},
            onHawkAppDigChanged: (_) {},
            onHawkTimestampChanged: (_) {},
            onHawkIncludePayloadHashChanged: (_) {},
            onOauth2CurrentTokenChanged: (_) {},
            onOauth2HeaderPrefixChanged: (_) {},
            onOauth2AutoRefreshTokenChanged: (_) {},
            onOauth2ShareTokenChanged: (_) {},
            onOauth2TokenNameChanged: (_) {},
            onOauth2GrantTypeChanged: (_) {},
            onOauth2CallbackUrlChanged: (_) {},
            onOauth2AuthUrlChanged: (_) {},
            onOauth2AccessTokenUrlChanged: (_) {},
            onOauth2ClientIdChanged: (_) {},
            onOauth2ClientSecretChanged: (_) {},
            onOauth2ScopeChanged: (_) {},
            onOauth2StateChanged: (_) {},
            onOauth2ClientAuthenticationChanged: (_) {},
            onOauth2RefreshTokenUrlChanged: (_) {},
            onOauth2AuthRequestParamsChanged: (_) {},
            onOauth2TokenRequestParamsChanged: (_) {},
            onOauth2RefreshRequestParamsChanged: (_) {},
            onOauth1SignatureMethodChanged: (_) {},
            onOauth1ConsumerKeyChanged: (_) {},
            onOauth1ConsumerSecretChanged: (_) {},
            onOauth1AccessTokenChanged: (_) {},
            onOauth1TokenSecretChanged: (_) {},
            onOauth1CallbackUrlChanged: (_) {},
            onOauth1VerifierChanged: (_) {},
            onOauth1TimestampChanged: (_) {},
            onOauth1NonceChanged: (_) {},
            onOauth1VersionChanged: (_) {},
            onOauth1RealmChanged: (_) {},
            onOauth1IncludeBodyHashChanged: (_) {},
            onAkamaiAccessTokenChanged: (_) {},
            onAkamaiClientTokenChanged: (_) {},
            onAkamaiClientSecretChanged: (_) {},
            onAkamaiNonceChanged: (_) {},
            onAkamaiTimestampChanged: (_) {},
            onAkamaiBaseUrlChanged: (_) {},
            onAkamaiHeadersToSignChanged: (_) {},
            onAkamaiMaxBodySizeChanged: (_) {},
            onAwsSignatureSourceChanged: (_) {},
            onAwsAccessKeyChanged: (_) {},
            onAwsSecretKeyChanged: (_) {},
            onAwsRegionChanged: (_) {},
            onAwsServiceNameChanged: (_) {},
            onAwsSessionTokenChanged: (_) {},
            onNtlmUsernameChanged: (_) {},
            onNtlmPasswordChanged: (_) {},
            onNtlmDomainChanged: (_) {},
            onNtlmWorkstationChanged: (_) {},
            onAsapAlgorithmChanged: (_) {},
            onAsapIssuerChanged: (_) {},
            onAsapAudienceChanged: (_) {},
            onAsapKeyIdChanged: (_) {},
            onAsapPrivateKeyChanged: (_) {},
            onAsapSubjectChanged: (_) {},
            onAsapAdditionalClaimsChanged: (_) {},
            onAsapExpiryChanged: (_) {},
            onJwtAlgorithmChanged: (_) {},
            onJwtSecretChanged: (_) {},
            onJwtSecretBase64EncodedChanged: (_) {},
            onJwtPayloadChanged: (_) {},
            onJwtRequestHeaderPrefixChanged: (_) {},
            onJwtHeadersChanged: (_) {},
            onBodyTypeChanged: (_) {},
            onBodyChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Key'), findsNWidgets(2));
    expect(find.text('Value'), findsNWidgets(2));
    expect(find.text('Add to'), findsOneWidget);
    expect(find.text('Header'), findsOneWidget);
    expect(find.byType(CTextField), findsNWidgets(2));

    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (widget) => widget is CTextField && widget.semanticLabel == 'Key',
        ),
        matching: find.byType(EditableText),
      ),
      'X-New-Key',
    );
    await tester.enterText(
      find.descendant(
        of: find.byWidgetPredicate(
          (widget) => widget is CTextField && widget.semanticLabel == 'Value',
        ),
        matching: find.byType(EditableText),
      ),
      'secret-2',
    );

    expect(names, ['X-New-Key']);
    expect(values, ['secret-2']);

    await tester.tap(find.text('Header'));
    await tester.pumpAndSettle();

    expect(find.byType(CMenu), findsOneWidget);
    final addToMenu = tester.widget<CMenu>(find.byType(CMenu));
    expect(
      addToMenu.props.items.whereType<CMenuItem>(),
      everyElement((item) => item.icon == null),
    );
    expect(find.text('Header'), findsNWidgets(2));
    expect(find.text('Query Param'), findsOneWidget);

    await tester.tap(find.text('Query Param'));
    await tester.pumpAndSettle();

    expect(addTos, [WorkspaceApiKeyAddTo.queryParam]);
  });

  testWidgets('hawk auth shows fields, advanced accordion, and payload hash', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final authIds = <String>[];
    final authKeys = <String>[];
    final algorithms = <WorkspaceHawkAlgorithm>[];
    final users = <String>[];
    final nanos = <String>[];
    final exts = <String>[];
    final appDigs = <String>[];
    final timestamps = <String>[];
    final payloadHashes = <bool>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkSpaceConfigTabs(
            request: workspaceSeedRequests().first.copyWith(
              authType: WorkspaceAuthType.hawkAuthentication,
              hawkAuthId: 'hawk-id-1',
              hawkAuthKey: 'hawk-key-1',
            ),
            onQueryParamsChanged: (_) {},
            onHeadersChanged: (_) {},
            onAuthTypeChanged: (_) {},
            onBearerTokenChanged: (_) {},
            onBasicUsernameChanged: (_) {},
            onBasicPasswordChanged: (_) {},
            onApiKeyNameChanged: (_) {},
            onApiKeyValueChanged: (_) {},
            onApiKeyAddToChanged: (_) {},
            onDigestUsernameChanged: (_) {},
            onDigestPasswordChanged: (_) {},
            onDigestRealmChanged: (_) {},
            onDigestNonceChanged: (_) {},
            onDigestAlgorithmChanged: (_) {},
            onDigestQopChanged: (_) {},
            onDigestNonceCountChanged: (_) {},
            onDigestClientNonceChanged: (_) {},
            onDigestOpaqueChanged: (_) {},
            onHawkAuthIdChanged: authIds.add,
            onHawkAuthKeyChanged: authKeys.add,
            onHawkAlgorithmChanged: algorithms.add,
            onHawkUserChanged: users.add,
            onHawkNanoChanged: nanos.add,
            onHawkExtChanged: exts.add,
            onHawkAppDigChanged: appDigs.add,
            onHawkTimestampChanged: timestamps.add,
            onHawkIncludePayloadHashChanged: payloadHashes.add,
            onOauth2CurrentTokenChanged: (_) {},
            onOauth2HeaderPrefixChanged: (_) {},
            onOauth2AutoRefreshTokenChanged: (_) {},
            onOauth2ShareTokenChanged: (_) {},
            onOauth2TokenNameChanged: (_) {},
            onOauth2GrantTypeChanged: (_) {},
            onOauth2CallbackUrlChanged: (_) {},
            onOauth2AuthUrlChanged: (_) {},
            onOauth2AccessTokenUrlChanged: (_) {},
            onOauth2ClientIdChanged: (_) {},
            onOauth2ClientSecretChanged: (_) {},
            onOauth2ScopeChanged: (_) {},
            onOauth2StateChanged: (_) {},
            onOauth2ClientAuthenticationChanged: (_) {},
            onOauth2RefreshTokenUrlChanged: (_) {},
            onOauth2AuthRequestParamsChanged: (_) {},
            onOauth2TokenRequestParamsChanged: (_) {},
            onOauth2RefreshRequestParamsChanged: (_) {},
            onOauth1SignatureMethodChanged: (_) {},
            onOauth1ConsumerKeyChanged: (_) {},
            onOauth1ConsumerSecretChanged: (_) {},
            onOauth1AccessTokenChanged: (_) {},
            onOauth1TokenSecretChanged: (_) {},
            onOauth1CallbackUrlChanged: (_) {},
            onOauth1VerifierChanged: (_) {},
            onOauth1TimestampChanged: (_) {},
            onOauth1NonceChanged: (_) {},
            onOauth1VersionChanged: (_) {},
            onOauth1RealmChanged: (_) {},
            onOauth1IncludeBodyHashChanged: (_) {},
            onAkamaiAccessTokenChanged: (_) {},
            onAkamaiClientTokenChanged: (_) {},
            onAkamaiClientSecretChanged: (_) {},
            onAkamaiNonceChanged: (_) {},
            onAkamaiTimestampChanged: (_) {},
            onAkamaiBaseUrlChanged: (_) {},
            onAkamaiHeadersToSignChanged: (_) {},
            onAkamaiMaxBodySizeChanged: (_) {},
            onAwsSignatureSourceChanged: (_) {},
            onAwsAccessKeyChanged: (_) {},
            onAwsSecretKeyChanged: (_) {},
            onAwsRegionChanged: (_) {},
            onAwsServiceNameChanged: (_) {},
            onAwsSessionTokenChanged: (_) {},
            onNtlmUsernameChanged: (_) {},
            onNtlmPasswordChanged: (_) {},
            onNtlmDomainChanged: (_) {},
            onNtlmWorkstationChanged: (_) {},
            onAsapAlgorithmChanged: (_) {},
            onAsapIssuerChanged: (_) {},
            onAsapAudienceChanged: (_) {},
            onAsapKeyIdChanged: (_) {},
            onAsapPrivateKeyChanged: (_) {},
            onAsapSubjectChanged: (_) {},
            onAsapAdditionalClaimsChanged: (_) {},
            onAsapExpiryChanged: (_) {},
            onJwtAlgorithmChanged: (_) {},
            onJwtSecretChanged: (_) {},
            onJwtSecretBase64EncodedChanged: (_) {},
            onJwtPayloadChanged: (_) {},
            onJwtRequestHeaderPrefixChanged: (_) {},
            onJwtHeadersChanged: (_) {},
            onBodyTypeChanged: (_) {},
            onBodyChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Hawk Auth ID'), findsNWidgets(2));
    expect(find.text('Hawk Auth Key'), findsNWidgets(2));
    expect(find.text('Algorithm'), findsOneWidget);
    expect(find.text('SHA-256'), findsOneWidget);
    expect(find.byType(CAccordion), findsOneWidget);
    expect(find.text('Advanced configuration'), findsOneWidget);
    expect(find.text('user'), findsNothing);
    expect(find.byType(CCheckbox), findsOneWidget);
    expect(find.text('Include payload hash'), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(CCheckbox)).dx,
      tester.getTopLeft(find.text('Hawk Auth ID').first).dx,
    );

    await tester.tap(find.text('Advanced configuration'));
    await tester.pumpAndSettle();

    expect(find.byType(CTextField), findsNWidgets(7));
    expect(find.text('user'), findsNWidgets(2));
    expect(find.text('nano'), findsNWidgets(2));
    expect(find.text('ext'), findsNWidgets(2));
    expect(find.text('appdig'), findsNWidgets(2));
    expect(find.text('Time stamp'), findsNWidgets(2));

    Future<void> enterHawkField(String label, String value) async {
      final field = find.descendant(
        of: find.byWidgetPredicate(
          (widget) => widget is CTextField && widget.semanticLabel == label,
        ),
        matching: find.byType(EditableText),
      );
      expect(field, findsOneWidget);
      await tester.enterText(field, value);
    }

    await enterHawkField('Hawk Auth ID', 'hawk-id-2');
    await enterHawkField('Hawk Auth Key', 'hawk-key-2');
    await enterHawkField('user', 'hawk-user-2');
    await enterHawkField('nano', 'hawk-nano-2');
    await enterHawkField('ext', 'hawk-ext-2');
    await enterHawkField('appdig', 'hawk-appdig-2');
    await enterHawkField('Time stamp', 'hawk-time-2');

    expect(authIds, ['hawk-id-2']);
    expect(authKeys, ['hawk-key-2']);
    expect(users, ['hawk-user-2']);
    expect(nanos, ['hawk-nano-2']);
    expect(exts, ['hawk-ext-2']);
    expect(appDigs, ['hawk-appdig-2']);
    expect(timestamps, ['hawk-time-2']);

    await tester.tap(find.text('SHA-256'));
    await tester.pumpAndSettle();

    final menu = tester.widget<CMenu>(find.byType(CMenu));
    expect(menu.props.items.whereType<CMenuItem>().map((item) => item.label), [
      'SHA-256',
      'SHA-1',
    ]);
    expect(
      menu.props.items.whereType<CMenuItem>(),
      everyElement((item) => item.icon == null),
    );

    await tester.tap(find.text('SHA-1').last);
    await tester.pumpAndSettle();

    expect(algorithms, [WorkspaceHawkAlgorithm.sha1]);

    await tester.tap(find.text('Include payload hash'));
    await tester.pumpAndSettle();

    expect(payloadHashes, [true]);
  });

  testWidgets('digest auth shows advanced fields in an accordion', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final usernames = <String>[];
    final passwords = <String>[];
    final realms = <String>[];
    final nonces = <String>[];
    final algorithms = <WorkspaceDigestAlgorithm>[];
    final qops = <String>[];
    final nonceCounts = <String>[];
    final clientNonces = <String>[];
    final opaques = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WorkSpaceConfigTabs(
            request: workspaceSeedRequests().first.copyWith(
              authType: WorkspaceAuthType.digestAuth,
              digestUsername: 'digest-user',
              digestPassword: 'digest-pass',
            ),
            onQueryParamsChanged: (_) {},
            onHeadersChanged: (_) {},
            onAuthTypeChanged: (_) {},
            onBearerTokenChanged: (_) {},
            onBasicUsernameChanged: (_) {},
            onBasicPasswordChanged: (_) {},
            onApiKeyNameChanged: (_) {},
            onApiKeyValueChanged: (_) {},
            onApiKeyAddToChanged: (_) {},
            onDigestUsernameChanged: usernames.add,
            onDigestPasswordChanged: passwords.add,
            onDigestRealmChanged: realms.add,
            onDigestNonceChanged: nonces.add,
            onDigestAlgorithmChanged: algorithms.add,
            onDigestQopChanged: qops.add,
            onDigestNonceCountChanged: nonceCounts.add,
            onDigestClientNonceChanged: clientNonces.add,
            onDigestOpaqueChanged: opaques.add,
            onHawkAuthIdChanged: (_) {},
            onHawkAuthKeyChanged: (_) {},
            onHawkAlgorithmChanged: (_) {},
            onHawkUserChanged: (_) {},
            onHawkNanoChanged: (_) {},
            onHawkExtChanged: (_) {},
            onHawkAppDigChanged: (_) {},
            onHawkTimestampChanged: (_) {},
            onHawkIncludePayloadHashChanged: (_) {},
            onOauth2CurrentTokenChanged: (_) {},
            onOauth2HeaderPrefixChanged: (_) {},
            onOauth2AutoRefreshTokenChanged: (_) {},
            onOauth2ShareTokenChanged: (_) {},
            onOauth2TokenNameChanged: (_) {},
            onOauth2GrantTypeChanged: (_) {},
            onOauth2CallbackUrlChanged: (_) {},
            onOauth2AuthUrlChanged: (_) {},
            onOauth2AccessTokenUrlChanged: (_) {},
            onOauth2ClientIdChanged: (_) {},
            onOauth2ClientSecretChanged: (_) {},
            onOauth2ScopeChanged: (_) {},
            onOauth2StateChanged: (_) {},
            onOauth2ClientAuthenticationChanged: (_) {},
            onOauth2RefreshTokenUrlChanged: (_) {},
            onOauth2AuthRequestParamsChanged: (_) {},
            onOauth2TokenRequestParamsChanged: (_) {},
            onOauth2RefreshRequestParamsChanged: (_) {},
            onOauth1SignatureMethodChanged: (_) {},
            onOauth1ConsumerKeyChanged: (_) {},
            onOauth1ConsumerSecretChanged: (_) {},
            onOauth1AccessTokenChanged: (_) {},
            onOauth1TokenSecretChanged: (_) {},
            onOauth1CallbackUrlChanged: (_) {},
            onOauth1VerifierChanged: (_) {},
            onOauth1TimestampChanged: (_) {},
            onOauth1NonceChanged: (_) {},
            onOauth1VersionChanged: (_) {},
            onOauth1RealmChanged: (_) {},
            onOauth1IncludeBodyHashChanged: (_) {},
            onAkamaiAccessTokenChanged: (_) {},
            onAkamaiClientTokenChanged: (_) {},
            onAkamaiClientSecretChanged: (_) {},
            onAkamaiNonceChanged: (_) {},
            onAkamaiTimestampChanged: (_) {},
            onAkamaiBaseUrlChanged: (_) {},
            onAkamaiHeadersToSignChanged: (_) {},
            onAkamaiMaxBodySizeChanged: (_) {},
            onAwsSignatureSourceChanged: (_) {},
            onAwsAccessKeyChanged: (_) {},
            onAwsSecretKeyChanged: (_) {},
            onAwsRegionChanged: (_) {},
            onAwsServiceNameChanged: (_) {},
            onAwsSessionTokenChanged: (_) {},
            onNtlmUsernameChanged: (_) {},
            onNtlmPasswordChanged: (_) {},
            onNtlmDomainChanged: (_) {},
            onNtlmWorkstationChanged: (_) {},
            onAsapAlgorithmChanged: (_) {},
            onAsapIssuerChanged: (_) {},
            onAsapAudienceChanged: (_) {},
            onAsapKeyIdChanged: (_) {},
            onAsapPrivateKeyChanged: (_) {},
            onAsapSubjectChanged: (_) {},
            onAsapAdditionalClaimsChanged: (_) {},
            onAsapExpiryChanged: (_) {},
            onJwtAlgorithmChanged: (_) {},
            onJwtSecretChanged: (_) {},
            onJwtSecretBase64EncodedChanged: (_) {},
            onJwtPayloadChanged: (_) {},
            onJwtRequestHeaderPrefixChanged: (_) {},
            onJwtHeadersChanged: (_) {},
            onBodyTypeChanged: (_) {},
            onBodyChanged: (_) {},
          ),
        ),
      ),
    );

    expect(find.byType(CTextField), findsNWidgets(2));
    expect(find.byType(CAccordion), findsOneWidget);
    expect(find.text('Advanced configuration'), findsOneWidget);

    final accordionTokens = tester.element(find.byType(CAccordion)).tokens;
    final accordionDecoration = tester.widget<DecoratedBox>(
      find
          .ancestor(
            of: find.text('Advanced configuration'),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    expect(
      (accordionDecoration.decoration as BoxDecoration).color,
      accordionTokens.layer01,
    );

    expect(find.text('Realm'), findsNothing);
    expect(find.text('Algorithm'), findsNothing);

    await tester.tap(find.text('Advanced configuration'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Api-dash auto-generates default values for some of these fields '
        'unless a value is specified.',
      ),
      findsOneWidget,
    );
    expect(find.byType(CTextField), findsNWidgets(8));
    expect(find.text('Realm'), findsNWidgets(2));
    expect(find.text('Nonce'), findsNWidgets(2));
    expect(find.text('Algorithm'), findsOneWidget);
    expect(find.text('MD5'), findsOneWidget);
    expect(find.text('Qop'), findsNWidgets(2));
    expect(find.text('Nonce count'), findsNWidgets(2));
    expect(find.text('Client nonce'), findsNWidgets(2));
    expect(find.text('Opaque'), findsNWidgets(2));

    Future<void> enterDigestField(String label, String value) async {
      final field = find.descendant(
        of: find.byWidgetPredicate(
          (widget) => widget is CTextField && widget.semanticLabel == label,
        ),
        matching: find.byType(EditableText),
      );
      expect(field, findsOneWidget);
      await tester.enterText(field, value);
    }

    await enterDigestField('Username', 'user-2');
    await enterDigestField('Password', 'pass-2');
    await enterDigestField('Realm', 'realm-2');
    await enterDigestField('Nonce', 'nonce-2');
    await enterDigestField('Qop', 'auth');
    await enterDigestField('Nonce count', '00000002');
    await enterDigestField('Client nonce', 'client-2');
    await enterDigestField('Opaque', 'opaque-2');

    expect(usernames, ['user-2']);
    expect(passwords, ['pass-2']);
    expect(realms, ['realm-2']);
    expect(nonces, ['nonce-2']);
    expect(qops, ['auth']);
    expect(nonceCounts, ['00000002']);
    expect(clientNonces, ['client-2']);
    expect(opaques, ['opaque-2']);

    await tester.tap(find.text('MD5'));
    await tester.pumpAndSettle();

    final menu = tester.widget<CMenu>(find.byType(CMenu));
    expect(menu.props.items.whereType<CMenuItem>().map((item) => item.label), [
      'MD5',
      'MD5-sess',
      'SHA-256',
      'SHA-256-sess',
      'SHA-512-256',
      'SHA-512-256-sess',
    ]);
    expect(
      menu.props.items.whereType<CMenuItem>(),
      everyElement((item) => item.icon == null),
    );

    await tester.tap(find.text('SHA-256-sess').last);
    await tester.pumpAndSettle();

    expect(algorithms, [WorkspaceDigestAlgorithm.sha256Sess]);
  });
}
