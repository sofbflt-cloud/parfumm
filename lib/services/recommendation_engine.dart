import 'dart:math' as math;

import '../data/perfumes.dart';
import '../data/scent_knowledge.dart';
import '../models/perfume.dart';

class RecommendationEngine {
  const RecommendationEngine._();

  /// Explainable offline matching based on explicit scent preferences.
  /// It does not infer personality or preference from a face image.
  static List<Recommendation> recommend({
    required Map<String, int> answers,
    required int warmth,
    required int projection,
    required int timeOfDay,
    List<Perfume> catalogue = perfumes,
  }) {
    final profile = <String, double>{
      for (final family in scentFamilies) family.id: 0,
    };

    for (final moment in scentMoments) {
      final vote = answers[moment.id] ?? 0;
      final weight = vote > 0 ? 1.0 : (vote < 0 ? -.6 : 0.0);
      for (final entry in moment.familyWeights.entries) {
        profile[entry.key] = (profile[entry.key] ?? 0) + weight * entry.value;
      }
    }

    final tilt = (warmth - 50) / 100;
    for (final family in const ['citrus', 'aquatic', 'green']) {
      profile[family] = (profile[family] ?? 0) - tilt * .6;
    }
    for (final family in const ['amber', 'gourmand', 'smoky', 'woody']) {
      profile[family] = (profile[family] ?? 0) + tilt * .6;
    }
    for (final key in profile.keys.toList()) {
      profile[key] = math.max(0, profile[key] ?? 0).toDouble();
    }
    if (!profile.values.any((value) => value > 0)) {
      profile['woody'] = .25;
      profile['citrus'] = .25;
      profile['amber'] = .25;
    }

    final desiredIntensity = 1 + (projection / 100) * 4;
    final results = catalogue.map((perfume) {
      final shape = _cosine(profile, perfume.profile);
      final strength = 1 - ((perfume.intensity - desiredIntensity).abs() / 4);
      final wantsNight = timeOfDay >= 60;
      final wantsDay = timeOfDay <= 40;
      final timeFit = perfume.occasion == 'any'
          ? .8
          : ((perfume.occasion == 'night' && wantsNight) ||
                  (perfume.occasion == 'day' && wantsDay))
              ? 1.0
              : (wantsNight || wantsDay ? .3 : .7);
      final score = ((shape * .7 + strength * .2 + timeFit * .1) * 100)
          .round()
          .clamp(0, 100)
          .toInt();

      final preferred = profile.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final matches = preferred
          .where((entry) =>
              entry.value > .05 && (perfume.profile[entry.key] ?? 0) >= .3)
          .take(2)
          .map((entry) => familyById(entry.key).label)
          .toList();

      final reasons = <String>[];
      if (matches.isNotEmpty) {
        reasons.add('يتوافق مع ميلك إلى الروائح ' + matches.join(' و'));
      }
      if (strength >= .75) {
        reasons.add(perfume.intensity <= 2
            ? 'خفيف وقريب من البشرة'
            : perfume.intensity >= 4
                ? 'حضور قوي كما اخترت'
                : 'متوازن للاستخدام اليومي');
      }
      if (perfume.occasion == 'night' && wantsNight) {
        reasons.add('مناسب للأجواء المسائية');
      } else if (perfume.occasion == 'day' && wantsDay) {
        reasons.add('اختيار مناسب للنهار');
      }
      if (reasons.isEmpty) reasons.add('اقتراح متوازن بناءً على اختياراتك');

      return Recommendation(perfume: perfume, score: score, reasons: reasons);
    }).toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return results;
  }

  static List<Perfume> similarTo(Perfume target, {int limit = 3}) {
    final ranked = perfumes
        .where((perfume) => perfume.id != target.id)
        .map((perfume) {
      final shared = target.allNotes.toSet().intersection(perfume.allNotes.toSet());
      final union = target.allNotes.toSet().union(perfume.allNotes.toSet());
      final noteSimilarity = union.isEmpty ? 0.0 : shared.length / union.length;
      final score =
          _cosine(target.profile, perfume.profile) * .7 + noteSimilarity * .3;
      return (perfume: perfume, score: score);
    }).toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return ranked.take(limit).map((entry) => entry.perfume).toList();
  }

  static double _cosine(Map<String, double> a, Map<String, double> b) {
    final keys = <String>{...a.keys, ...b.keys};
    var dot = 0.0;
    var normA = 0.0;
    var normB = 0.0;
    for (final key in keys) {
      final x = a[key] ?? 0;
      final y = b[key] ?? 0;
      dot += x * y;
      normA += x * x;
      normB += y * y;
    }
    final denominator = math.sqrt(normA) * math.sqrt(normB);
    return denominator == 0 ? 0 : dot / denominator;
  }
}
