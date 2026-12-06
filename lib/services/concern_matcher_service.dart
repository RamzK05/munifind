import '../models/municipal_service.dart';

class ConcernMatch {
  const ConcernMatch({
    required this.service,
    required this.score,
    required this.matchedTerms,
  });

  final MunicipalService service;
  final int score;
  final List<String> matchedTerms;
}

class ConcernMatcherService {
  const ConcernMatcherService();

  /// Ranks sample services by explicit keyword matches in a resident's concern.
  List<ConcernMatch> match(
    String concern,
    Iterable<MunicipalService> services, {
    int limit = 5,
  }) {
    final normalizedConcern = concern.toLowerCase().trim();
    if (normalizedConcern.isEmpty) return const [];

    final matches = <ConcernMatch>[];
    for (final service in services) {
      final terms = service.keywords
          .where((keyword) => _containsTerm(normalizedConcern, keyword))
          .toSet()
          .toList();
      if (terms.isEmpty) continue;

      final score = terms.fold<int>(
        0,
        (total, term) => total + (term.contains(' ') ? 3 : 1),
      );
      matches.add(
        ConcernMatch(service: service, score: score, matchedTerms: terms),
      );
    }

    matches.sort((a, b) => b.score.compareTo(a.score));
    return matches.take(limit).toList(growable: false);
  }

  bool _containsTerm(String concern, String keyword) {
    final escapedKeyword = RegExp.escape(keyword.toLowerCase());
    final expression = RegExp(
      r'\b' + escapedKeyword + r'\b',
      caseSensitive: false,
    );
    return expression.hasMatch(concern);
  }
}
