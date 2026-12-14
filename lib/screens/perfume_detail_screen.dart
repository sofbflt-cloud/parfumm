import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/perfume.dart';
import '../services/recommendation_engine.dart';
import '../state/app_state.dart';
import '../widgets/perfume_visual.dart';

class PerfumeDetailScreen extends StatefulWidget {
  const PerfumeDetailScreen({required this.perfume, super.key});

  final Perfume perfume;

  @override
  State<PerfumeDetailScreen> createState() => _PerfumeDetailScreenState();
}

class _PerfumeDetailScreenState extends State<PerfumeDetailScreen> {
  double _dryDown = 0;

  @override
  Widget build(BuildContext context) {
    final perfume = widget.perfume;
    final compared = context.select<AppState, bool>(
      (state) => state.isCompared(perfume.id),
    );
    final phase = _dryDown < 33
        ? ('الافتتاحية', perfume.topNotes)
        : _dryDown < 70
            ? ('قلب العطر', perfume.heartNotes)
            : ('القاعدة', perfume.baseNotes);
    final similar = RecommendationEngine.similarTo(perfume);

    return Scaffold(
      appBar: AppBar(
        title: Text(perfume.name),
        centerTitle: true,
        backgroundColor: const Color(0xFFF7F3EC),
        actions: [
          IconButton(
            tooltip: 'إضافة إلى المقارنة',
            onPressed: () {
              final changed =
                  context.read<AppState>().toggleCompare(perfume.id);
              if (!changed && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('يمكن مقارنة ثلاثة عطور كحد أقصى'),
                  ),
                );
              }
            },
            icon: Icon(
              compared ? Icons.check_circle : Icons.compare_arrows_rounded,
              color: const Color(0xFF9B7954),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
        children: [
          SizedBox(
            height: 250,
            child: PerfumeVisual(
              colorValue: perfume.accentValue,
              monogram: perfume.name.substring(0, 1),
              large: true,
            ),
          ),
          const SizedBox(height: 19),
          Text(
            perfume.brand,
            style: const TextStyle(
              color: Color(0xFF9B7954),
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            perfume.name,
            style: const TextStyle(
              fontSize: 29,
              fontWeight: FontWeight.w800,
              color: Color(0xFF252722),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            perfume.tagline,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF77736C),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _InfoPill(
                icon: Icons.bolt_rounded,
                text: 'القوة ' + perfume.intensity.toString() + '/5',
              ),
              const SizedBox(width: 7),
              _InfoPill(
                icon: Icons.schedule_rounded,
                text: 'ثبات تقديري ' + perfume.longevityHours.toString() + ' ساعات',
              ),
            ],
          ),
          const SizedBox(height: 23),
          const _SectionTitle(title: 'قصة الرائحة'),
          const SizedBox(height: 8),
          Text(
            perfume.story,
            style: const TextStyle(
              fontSize: 13,
              height: 1.9,
              color: Color(0xFF5F5E58),
            ),
          ),
          const SizedBox(height: 22),
          const _SectionTitle(title: 'الهرم العطري'),
          const SizedBox(height: 11),
          _NoteLevel(
            title: 'النوتات العليا',
            subtitle: 'الانطباع الأول',
            notes: perfume.topNotes,
            color: const Color(0xFFD3A64B),
          ),
          _NoteLevel(
            title: 'قلب العطر',
            subtitle: 'الشخصية الأساسية',
            notes: perfume.heartNotes,
            color: const Color(0xFFB87D83),
          ),
          _NoteLevel(
            title: 'النوتات القاعدية',
            subtitle: 'الأثر الذي يبقى',
            notes: perfume.baseNotes,
            color: const Color(0xFF7E7B68),
          ),
          const SizedBox(height: 22),
          const _SectionTitle(title: 'تطوّر الرائحة على البشرة'),
          const SizedBox(height: 7),
          const Text(
            'حرّك المؤشر لمشاهدة المرحلة العطرية التي تبرز خلال الوقت.',
            style: TextStyle(fontSize: 11, color: Color(0xFF858078)),
          ),
          Slider(
            value: _dryDown,
            onChanged: (value) => setState(() => _dryDown = value),
            activeColor: const Color(0xFF9B7954),
            inactiveColor: const Color(0xFFE5DCCF),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('البداية', style: TextStyle(fontSize: 10)),
              Text('بعد ساعات', style: TextStyle(fontSize: 10)),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFECE5DA)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  phase.$1,
                  style: const TextStyle(
                    color: Color(0xFF9B7954),
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: phase.$2.map((note) => Chip(
                    label: Text(note),
                    backgroundColor: const Color(0xFFF4EFE7),
                    side: BorderSide.none,
                    labelStyle: const TextStyle(fontSize: 11),
                  )).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const _SectionTitle(title: 'قد يعجبك أيضاً'),
          const SizedBox(height: 10),
          ...similar.map(
            (item) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: SizedBox(
                width: 52,
                height: 58,
                child: PerfumeVisual(
                  colorValue: item.accentValue,
                  monogram: item.name.substring(0, 1),
                ),
              ),
              title: Text(
                item.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(item.brand),
              trailing: const Icon(Icons.chevron_left_rounded),
              onTap: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => PerfumeDetailScreen(perfume: item),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'معلومات العرض تجريبية؛ قد يختلف أداء العطر باختلاف البشرة والبيئة وطريقة الاستخدام.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Color(0xFF99938A)),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 11),
        decoration: BoxDecoration(
          color: const Color(0xFFEFE8DC),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: const Color(0xFF8E704E)),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        color: Color(0xFF292B26),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _NoteLevel extends StatelessWidget {
  const _NoteLevel({
    required this.title,
    required this.subtitle,
    required this.notes,
    required this.color,
  });

  final String title;
  final String subtitle;
  final List<String> notes;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFECE5DA)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 45,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF8D877E),
                  ),
                ),
              ],
            ),
          ),
          Flexible(
            flex: 2,
            child: Text(
              notes.join(' • '),
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontSize: 11,
                height: 1.5,
                color: Color(0xFF5F5B55),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
