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
}
