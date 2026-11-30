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
}
