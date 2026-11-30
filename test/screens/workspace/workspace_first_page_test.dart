import 'package:apidash/features/workspace/screen/work_space.dart';
import 'package:apidash/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('ApiDashApp starts on the workspace', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ApiDashApp()));

    expect(find.byType(WorkSpace), findsOneWidget);
    expect(find.text('A new start'), findsNothing);
    expect(find.text('Getting started'), findsNothing);
  });
}
