import 'dart:math' as math;

import 'package:cc_domain/features/memory/domain/services/memory_mmr.dart';
import 'package:test/test.dart';

/// The straightforward MMR the production code must stay equivalent to:
/// every round re-scores every remaining candidate against every selected one.
List<T> _bruteForce<T>(List<MmrItem<T>> items, double lambda, int topK) {
  final limit = topK < 0 ? 0 : topK;
  if (limit == 0) {
    return <T>[];
  }
  if (items.length <= 1) {
    return items.take(limit).map((i) => i.value).toList();
  }
  final sorted = [...items]..sort((l, r) => r.score.compareTo(l.score));
  final selected = <MmrItem<T>>[sorted.first];
  final remaining = sorted.sublist(1);
  while (remaining.isNotEmpty && selected.length < limit) {
    var bestIdx = 0;
    var bestScore = double.negativeInfinity;
    for (var i = 0; i < remaining.length; i++) {
      var maxSim = 0.0;
      for (final s in selected) {
        final sim = jaccardSimilarity(remaining[i].content, s.content);
        if (sim > maxSim) {
          maxSim = sim;
        }
      }
      final mmr = lambda * remaining[i].score - (1.0 - lambda) * maxSim;
      if (mmr > bestScore) {
        bestScore = mmr;
        bestIdx = i;
      }
    }
    selected.add(remaining.removeAt(bestIdx));
  }
  if (selected.length < limit) {
    selected.addAll(remaining.take(limit - selected.length));
  }
  return selected.map((i) => i.value).toList();
}

void main() {
  group('jaccardSimilarity', () {
    test('lowercases, splits on any whitespace and ignores empties', () {
      expect(jaccardSimilarity('A b\tc', ' a  B\nd '), closeTo(2 / 4, 1e-12));
      expect(jaccardSimilarity('same words', 'same words'), 1);
      expect(jaccardSimilarity('', 'x'), 0);
      expect(jaccardSimilarity('   ', 'x'), 0);
    });
  });

  group('mmrRerank', () {
    test('matches the brute-force rerank on a fixed 50-item input', () {
      final random = math.Random(7);
      const vocabulary = [
        'deploy',
        'target',
        'prod',
        'staging',
        'user',
        'prefers',
        'dark',
        'mode',
        'tests',
        'run',
        'nightly',
        'release',
        'notes',
        'owner',
      ];
      final items = [
        for (var i = 0; i < 50; i++)
          MmrItem<int>(
            value: i,
            // Coarse scores so ties are exercised.
            score: (random.nextInt(8) + 1) / 8,
            content: [
              for (var w = 0; w < 2 + random.nextInt(5); w++)
                vocabulary[random.nextInt(vocabulary.length)],
            ].join(_separator(random)),
          ),
      ];
      for (final lambda in [0.0, 0.3, 0.7, 1.0]) {
        for (final topK in [0, 1, 5, 10, 60]) {
          expect(
            mmrRerank(items, lambda: lambda, topK: topK),
            _bruteForce(items, lambda, topK),
            reason: 'lambda $lambda topK $topK',
          );
        }
      }
    });
  });
}

String _separator(math.Random random) => random.nextBool() ? ' ' : '  ';
