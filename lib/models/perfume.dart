import 'package:flutter/material.dart';

class Perfume {
  const Perfume({
    required this.id,
    required this.name,
    required this.brand,
    required this.tagline,
    required this.story,
    required this.topNotes,
    required this.heartNotes,
    required this.baseNotes,
    required this.profile,
    required this.intensity,
    required this.longevityHours,
    required this.occasion,
    required this.season,
    required this.accentValue,
    this.year = 2025,
  });

  final String id;
  final String name;
  final String brand;
  final String tagline;
  final String story;
  final List<String> topNotes;
  final List<String> heartNotes;
  final List<String> baseNotes;
  final Map<String, double> profile;
  final int intensity;
  final int longevityHours;
  final String occasion;
  final String season;
  final int accentValue;
  final int year;

  Color get accent => Color(accentValue);
  List<String> get allNotes => [...topNotes, ...heartNotes, ...baseNotes];
}

class Recommendation {
  const Recommendation({
    required this.perfume,
    required this.score,
    required this.reasons,
  });

  final Perfume perfume;
  final int score;
  final List<String> reasons;
}
