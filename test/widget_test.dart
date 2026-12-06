import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:munifind/main.dart';

void main() {
  testWidgets('theme button switches between light and dark modes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    expect(
      Theme.of(tester.element(find.text('MuniFind: Municipal Service Finder')))
          .brightness,
      Brightness.light,
    );

    await tester.tap(find.byKey(const Key('theme-mode-toggle')));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('MuniFind: Municipal Service Finder')))
          .brightness,
      Brightness.dark,
    );

    await tester.tap(find.byKey(const Key('theme-mode-toggle')));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('MuniFind: Municipal Service Finder')))
          .brightness,
      Brightness.light,
    );
  });

  testWidgets('navigation adapts from phone to tablet and desktop layouts', (
    WidgetTester tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const MuniFindApp());
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.binding.setSurfaceSize(const Size(768, 1024));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.binding.setSurfaceSize(const Size(1280, 800));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(
      tester.getSize(find.byType(NavigationRail)).width,
      lessThanOrEqualTo(90),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('resident can submit a Cabadbaran service inquiry', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    expect(find.text('MuniFind: Municipal Service Finder'), findsOneWidget);
    expect(
      find.text('Find the right municipal service,\noffice, and requirements.'),
      findsOneWidget,
    );
    expect(find.text('Cabadbaran City'), findsOneWidget);

    await tester.tap(find.byKey(const Key('nav-directions')));
    await tester.pumpAndSettle();
    expect(find.text('How to Get Assistance'), findsOneWidget);
    expect(
      find.textContaining('not a verified municipal floor plan'),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('office-room-bplo')));
    await tester.pumpAndSettle();
    expect(
      find.text('Business Permits & Licensing Office (BPLO)'),
      findsWidgets,
    );
    expect(find.text('Sample Room 2'), findsOneWidget);
    expect(
      find.textContaining('Official room location is not verified'),
      findsNothing,
    );
    expect(find.text('How to get there'), findsOneWidget);

    await tester.tap(find.byKey(const Key('nav-ask')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('concern-input')),
      'I need a cedula for local use',
    );
    await tester.tap(find.byKey(const Key('find-matches')));
    await tester.pumpAndSettle();

    expect(find.text('Recommended for you'), findsOneWidget);
    expect(find.text('Community Tax Certificate (Cedula)'), findsOneWidget);
    expect(find.text('cedula'), findsOneWidget);

    await tester.ensureVisible(find.text('Send a question to this office'));
    await tester.tap(find.text('Send a question to this office'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-updates')));
    await tester.pumpAndSettle();

    expect(
      find.text('Question about community tax certificate (cedula)'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Switch user role'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Municipal staff'));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Jamie'), findsOneWidget);
  });
}
