import 'package:flutter_test/flutter_test.dart';
import 'package:parfumm/data/perfumes.dart';
import 'package:parfumm/data/scent_knowledge.dart';
import 'package:parfumm/services/recommendation_engine.dart';

void main() {
  group('RecommendationEngine', () {
    test('returns the catalogue ranked from highest to lowest', () {
      final results = RecommendationEngine.recommend(
        answers: {'wood': 1, 'resin': 1, 'sea': -1},
        warmth: 75,
        projection: 80,
        timeOfDay: 90,
      );

      expect(results.length, perfumes.length);
      for (var i = 1; i < results.length; i++) {
        expect(results[i - 1].score,
            greaterThanOrEqualTo(results[i].score));
      }
    });

    test('keeps all recommendation scores between zero and one hundred', () {
      final results = RecommendationEngine.recommend(
        answers: {for (final moment in scentMoments) moment.id: 0},
        warmth: 50,
        projection: 50,
        timeOfDay: 50,
      );

      expect(results, isNotEmpty);
      for (final result in results) {
        expect(result.score, inInclusiveRange(0, 100));
      }
    });

    test('similar fragrances exclude the selected fragrance', () {
      final results = RecommendationEngine.similarTo(perfumes.first);

      expect(results, isNotEmpty);
      expect(results.any((item) => item.id == perfumes.first.id), isFalse);
    });
  });
}
