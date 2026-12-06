import 'package:flutter_test/flutter_test.dart';
import 'package:munifind/data/mock_data.dart';
import 'package:munifind/services/concern_matcher_service.dart';

void main() {
  final matcher = ConcernMatcherService();
  final services = createMockServices();

  test('matches common Cabadbaran service terms to the right office', () {
    final cases = {
      'I need a cedula': 'treasurer-cedula',
      'How do I get a birth certificate?': 'lcr-birth-record',
      'I need a business permit': 'bplo-new-permit',
      'Where can I pay property tax?': 'treasurer-rpt',
      'I need a sanitary permit': 'cho-sanitary-permit',
      'I need a health certificate': 'cho-health-certificate',
      'I need senior citizen and PWD support': 'cswdo-senior-pwd',
      'There is a flood emergency': 'cdrrmo-advisories',
    };

    for (final entry in cases.entries) {
      final matches = matcher.match(entry.key, services);

      expect(matches, isNotEmpty, reason: entry.key);
      expect(matches.first.service.id, entry.value, reason: entry.key);
      expect(matches.first.service.office, isNotEmpty, reason: entry.key);
      expect(matches.first.matchedTerms, isNotEmpty, reason: entry.key);
    }
  });

  test(
    'ranks multi-term matches and returns no guesses for unrelated text',
    () {
      final matches = matcher.match(
        'I need a birth certificate and birth record',
        services,
      );

      expect(matches.first.service.id, 'lcr-birth-record');
      expect(matcher.match('hello there', services), isEmpty);
      expect(matcher.match('', services), isEmpty);
    },
  );
}
