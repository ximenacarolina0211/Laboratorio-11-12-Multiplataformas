import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_login_app/main.dart';

void main() {
  testWidgets('inicia en la pantalla de acceso', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Warehouse Access'), findsOneWidget);
    expect(find.byType(CupertinoTextField), findsNWidgets(2));
  });

  testWidgets('navega al almacén desde el acceso', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('ENTER WAREHOUSE'));
    await tester.pumpAndSettle();

    expect(find.text('Warehouse Pro'), findsOneWidget);
    expect(find.byType(CupertinoTabBar), findsOneWidget);
  });
}
