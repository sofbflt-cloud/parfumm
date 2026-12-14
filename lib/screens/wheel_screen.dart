import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/scent_knowledge.dart';
import '../state/app_state.dart';

class WheelScreen extends StatelessWidget {
  const WheelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final selected = familyById(state.selectedFamily);
    final selectedIndex =
        scentFamilies.indexWhere((family) => family.id == selected.id);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
      children: [
        const Text(
          'عجلة العائلات العطرية',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        const Text(
          'كل عطر يتكوّن من عائلة أو أكثر. اختر قسماً لتتعرف على طابعه ونوتاته.',
          style: TextStyle(
            color: Color(0xFF77736C),
            fontSize: 12,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: SizedBox(
            width: 280,
            height: 280,
            child: CustomPaint(
              painter: _FragranceWheelPainter(selectedIndex: selectedIndex),
              child: Center(
                child: Container(
                  width: 88,
                  height: 88,
                  decoration: const BoxDecoration(
                    color: Color(0xFF28302A),
                    shape: BoxShape.circle,
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.spa_rounded,
                          color: Color(0xFFD5B58B), size: 24),
                      SizedBox(height: 3),
                      Text(
                        'SCENT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          letterSpacing: 2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: scentFamilies.map((family) {
            final isSelected = family.id == selected.id;
            return ChoiceChip(
              label: Text(family.label),
              selected: isSelected,
              onSelected: (_) =>
                  context.read<AppState>().selectFamily(family.id),
              selectedColor: Color(family.colorValue).withOpacity(.2),
              backgroundColor: Colors.white,
              side: BorderSide(
                color: isSelected
                    ? Color(family.colorValue)
                    : const Color(0xFFECE5DA),
              ),
              labelStyle: TextStyle(
                color: isSelected
                    ? Color(family.colorValue)
                    : const Color(0xFF6F6B64),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFECE5DA)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Color(selected.colorValue),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'العائلة ' + selected.label,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                selected.description,
                style: const TextStyle(
                  color: Color(0xFF77736C),
                  fontSize: 12,
                  height: 1.7,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'النوتات المرتبطة',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
              ),
              const SizedBox(height: 9),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: selected.notes.map((note) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Color(selected.colorValue).withOpacity(.11),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      note,
                      style: TextStyle(
                        color: Color(selected.colorValue),
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FragranceWheelPainter extends CustomPainter {
  const _FragranceWheelPainter({required this.selectedIndex});

  final int selectedIndex;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * .43;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final sweep = 2 * math.pi / scentFamilies.length;

    for (var i = 0; i < scentFamilies.length; i++) {
      final family = scentFamilies[i];
      final start = -math.pi / 2 + i * sweep + .025;
      final selected = i == selectedIndex;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = selected ? radius * .34 : radius * .29
        ..strokeCap = StrokeCap.butt
        ..color = Color(family.colorValue).withOpacity(selected ? 1 : .64);
      canvas.drawArc(rect, start, sweep - .05, false, paint);

      final mid = start + (sweep - .05) / 2;
      final labelRadius = radius * .78;
      final labelCenter = center +
          Offset(math.cos(mid) * labelRadius, math.sin(mid) * labelRadius);
      final painter = TextPainter(
        text: TextSpan(
          text: family.shortLabel,
          style: TextStyle(
            color: Colors.white,
            fontSize: 9,
            fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
          ),
        ),
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
      )..layout(maxWidth: 44);
      painter.paint(
        canvas,
        labelCenter - Offset(painter.width / 2, painter.height / 2),
      );
    }
    canvas.drawCircle(
      center,
      radius * .47,
      Paint()..color = const Color(0xFFF7F3EC),
    );
  }

  @override
  bool shouldRepaint(covariant _FragranceWheelPainter oldDelegate) =>
      oldDelegate.selectedIndex != selectedIndex;
}
