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

  testWidgets('resident home no longer offers Ask Muni', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    expect(find.byKey(const Key('nav-ask')), findsNothing);
    expect(find.byKey(const Key('open-concern-matcher')), findsNothing);
    expect(find.byKey(const Key('concern-input')), findsNothing);
    expect(find.text('Ask Muni'), findsNothing);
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
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(const MuniFindApp());

    await tester.tap(find.byKey(const Key('nav-services')));
    await tester.pumpAndSettle();
    final service = find.text('Birth certificate and registration').first;
    await tester.ensureVisible(service);
    await tester.tap(service);
    await tester.pumpAndSettle();

    expect(find.text('Requirements'), findsOneWidget);
    expect(find.text('Steps'), findsOneWidget);
    expect(find.text('Responsible office'), findsOneWidget);
    expect(find.text('Ask about this service'), findsNothing);
    expect(find.text('Location not yet verified'), findsOneWidget);
    expect(
      find.byKey(const Key('service-office-directory-lcr-birth-record')),
      findsOneWidget,
    );

    final requirement = find.byKey(
      const Key('requirement-check-lcr-birth-record-0'),
    );
    await tester.ensureVisible(requirement);
    expect(tester.widget<Checkbox>(requirement).value, isFalse);
    await tester.tap(requirement);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(requirement).value, isTrue);

    Navigator.of(tester.element(requirement)).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Birth certificate and registration').first);
    await tester.pumpAndSettle();

    expect(tester.widget<Checkbox>(requirement).value, isTrue);
    expect(find.text('View office in directory'), findsOneWidget);
    expect(find.text('Show directions'), findsOneWidget);

    Navigator.of(tester.element(requirement)).pop();
    await tester.pumpAndSettle();
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    await tester.pumpAndSettle();
    final desktopService = find
        .text('Birth certificate and registration')
        .first;
    await tester.ensureVisible(desktopService);
    await tester.tap(desktopService);
    await tester.pumpAndSettle();

    expect(tester.widget<Checkbox>(requirement).value, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('resident can search for marriage service in Bisaya', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    await tester.tap(find.byKey(const Key('nav-services')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('services-search')), 'kasal');
    await tester.pumpAndSettle();

    expect(find.text('Marriage certificate and registration'), findsOneWidget);
    expect(find.text('Birth certificate and registration'), findsNothing);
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
      'Office of the Municipal Treasurer',
    );
    await tester.pumpAndSettle();
    expect(find.text('Office of the Municipal Treasurer'), findsWidgets);
    expect(
      find.text('Office of the Municipal Civil Registrar (MCR)'),
      findsNothing,
    );

    final directionsButton = find.byKey(
      const Key('office-directions-treasurer'),
    );
    await tester.ensureVisible(directionsButton);
    await tester.tap(directionsButton);
    await tester.pumpAndSettle();
    expect(find.text('How to Get Assistance'), findsOneWidget);
    expect(find.text('Office of the Municipal Treasurer'), findsWidgets);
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

  testWidgets('resident can view sample directions and switch to staff', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MuniFindApp());

    expect(find.text('MuniFind: Municipal Service Finder'), findsOneWidget);
    expect(
      find.text('Find the right municipal service,\noffice, and requirements.'),
      findsOneWidget,
    );
    expect(find.text('Santiago'), findsOneWidget);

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
      find.text('Municipal Business Permits and Licensing Office (BPLO)'),
      findsWidgets,
    );
    expect(find.text('Sample Room 2'), findsOneWidget);
    expect(
      find.textContaining('Official room location is not verified'),
      findsNothing,
    );
    expect(find.text('How to get there'), findsOneWidget);

    await tester.tap(find.byTooltip('Switch user role'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Municipal staff'));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Jamie'), findsOneWidget);
  });
}
