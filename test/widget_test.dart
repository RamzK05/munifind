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

  testWidgets('resident can check and retain service checklist items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    await tester.tap(find.byKey(const Key('nav-services')));
    await tester.pumpAndSettle();
    final service = find.text('Birth certificate and registration').first;
    await tester.ensureVisible(service);
    await tester.tap(service);
    await tester.pumpAndSettle();

    final requirement = find.byKey(
      const Key('requirement-check-lcr-birth-record-0'),
    );
    await tester.ensureVisible(requirement);
    expect(tester.widget<CheckboxListTile>(requirement).value, isFalse);
    await tester.tap(requirement);
    await tester.pumpAndSettle();
    expect(tester.widget<CheckboxListTile>(requirement).value, isTrue);

    Navigator.of(tester.element(requirement)).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Birth certificate and registration').first);
    await tester.pumpAndSettle();

    expect(tester.widget<CheckboxListTile>(requirement).value, isTrue);
  });

  testWidgets('resident can find an office and open its sample directions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    await tester.tap(find.byKey(const Key('nav-offices')));
    await tester.pumpAndSettle();
    expect(find.text('Municipal offices'), findsOneWidget);
    expect(find.text('Phone contact not provided'), findsWidgets);
    expect(find.text('Email contact not provided'), findsWidgets);

    await tester.enterText(
      find.byKey(const Key('office-directory-search')),
      'Office of the City Treasurer',
    );
    await tester.pumpAndSettle();
    expect(find.text('Office of the City Treasurer'), findsWidgets);
    expect(
      find.text('Office of the Local Civil Registrar (LCR)'),
      findsNothing,
    );

    final directionsButton = find.byKey(
      const Key('office-directions-treasurer'),
    );
    await tester.ensureVisible(directionsButton);
    await tester.tap(directionsButton);
    await tester.pumpAndSettle();
    expect(find.text('How to Get Assistance'), findsOneWidget);
    expect(find.text('Office of the City Treasurer'), findsWidgets);
  });

  testWidgets('administrator can edit office contacts for residents', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    await tester.tap(find.byTooltip('Switch user role'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('System admin'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('admin-nav-offices')));
    await tester.pumpAndSettle();

    final editOffice = find.byKey(const Key('edit-office-lcr'));
    await tester.ensureVisible(editOffice);
    await tester.tap(editOffice);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('office-phone-input')),
      '555-0101',
    );
    await tester.enterText(
      find.byKey(const Key('office-email-input')),
      'lcr@example.test',
    );
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Switch user role'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resident'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('nav-offices')));
    await tester.pumpAndSettle();

    expect(find.text('Phone: 555-0101'), findsOneWidget);
    expect(find.text('Email: lcr@example.test'), findsOneWidget);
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
