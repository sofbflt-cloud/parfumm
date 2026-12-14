import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/perfumes.dart';
import '../models/perfume.dart';
import '../state/app_state.dart';
import '../widgets/perfume_visual.dart';
import 'perfume_detail_screen.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final selected = perfumes
        .where((perfume) => state.compareIds.contains(perfume.id))
        .toList();

    if (selected.isEmpty) return const _EmptyCompare();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'مقارنة العطور',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
            ),
            TextButton(
              onPressed: () => context.read<AppState>().clearCompare(),
              child: const Text(
                'مسح المقارنة',
                style: TextStyle(color: Color(0xFF98744E), fontSize: 11),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          'حدّد حتى ثلاثة عطور من صفحة «اكتشف». المختار الآن: ' +
              selected.length.toString() +
              '/3',
          style: const TextStyle(color: Color(0xFF77736C), fontSize: 11),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 330,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: selected.length,
            separatorBuilder: (_, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) => _CompareColumn(
              perfume: selected[index],
              onRemove: () =>
                  context.read<AppState>().removeCompare(selected[index].id),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'مقارنة سريعة',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        const SizedBox(height: 10),
        _MetricRow(
          label: 'قوة الحضور',
          values: selected.map((p) => p.intensity.toString() + ' من 5').toList(),
        ),
        _MetricRow(
          label: 'الثبات التقديري',
          values: selected
              .map((p) => p.longevityHours.toString() + ' ساعات')
              .toList(),
        ),
        _MetricRow(
          label: 'المناسبة',
          values: selected.map((p) => _occasionLabel(p.occasion)).toList(),
        ),
        _MetricRow(
          label: 'الموسم',
          values: selected.map((p) => p.season).toList(),
        ),
        const SizedBox(height: 18),
        const Text(
          'النوتات المشتركة',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        const SizedBox(height: 9),
        _SharedNotes(perfumes: selected),
      ],
    );
  }

  static String _occasionLabel(String value) {
    switch (value) {
      case 'day':
        return 'نهار';
      case 'night':
        return 'مساء';
      default:
        return 'متعدد الاستخدام';
    }
  }
}

class _CompareColumn extends StatelessWidget {
  const _CompareColumn({required this.perfume, required this.onRemove});

  final Perfume perfume;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFECE5DA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  perfume.brand,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF9B7954),
                    letterSpacing: 1,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.close_rounded, size: 17),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          SizedBox(
            height: 130,
            width: double.infinity,
            child: PerfumeVisual(
              colorValue: perfume.accentValue,
              monogram: perfume.name.substring(0, 1),
            ),
          ),
          const SizedBox(height: 9),
          Text(
            perfume.name,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          Text(
            perfume.tagline,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF77736C),
              height: 1.4,
            ),
          ),
          const Spacer(),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PerfumeDetailScreen(perfume: perfume),
                ),
              ),
              child: const Text('التفاصيل'),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow({required this.label, required this.values});

  final String label;
  final List<String> values;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFECE5DA)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 11),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < values.length; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: i == 0 ? 0 : 5),
                    child: Text(
                      values[i],
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF77736C),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SharedNotes extends StatelessWidget {
  const _SharedNotes({required this.perfumes});

  final List<Perfume> perfumes;

  @override
  Widget build(BuildContext context) {
    final shared = perfumes.first.allNotes.toSet();
    for (final perfume in perfumes.skip(1)) {
      shared.retainAll(perfume.allNotes.toSet());
    }

    if (shared.isEmpty) {
      return const Text(
        'لا توجد نوتات مشتركة بين العطور المحددة.',
        style: TextStyle(color: Color(0xFF77736C), fontSize: 11),
      );
    }

    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: shared
          .map(
            (note) => Chip(
              label: Text(note),
              backgroundColor: const Color(0xFFEFE7DB),
              side: BorderSide.none,
              labelStyle: const TextStyle(fontSize: 10),
            ),
          )
          .toList(),
    );
  }
}

class _EmptyCompare extends StatelessWidget {
  const _EmptyCompare();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 78,
              height: 78,
              decoration: const BoxDecoration(
                color: Color(0xFFEDE5D9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.compare_arrows_rounded,
                size: 35,
                color: Color(0xFF8F714F),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'قارن قبل أن تختار',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 7),
            const Text(
              'من صفحة «اكتشف»، اضغط علامة المقارنة على عطرين أو ثلاثة لمشاهدة النوتات والقوة والثبات جنباً إلى جنب.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF77736C),
                fontSize: 12,
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
