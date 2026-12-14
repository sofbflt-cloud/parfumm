import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/scent_knowledge.dart';
import '../models/perfume.dart';
import '../services/recommendation_engine.dart';
import '../state/app_state.dart';
import '../widgets/perfume_visual.dart';
import 'perfume_detail_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final Map<String, int> _answers = {};
  double _warmth = 50;
  double _projection = 50;
  double _time = 50;

  void _showRecommendations() {
    final results = RecommendationEngine.recommend(
      answers: _answers,
      warmth: _warmth.round(),
      projection: _projection.round(),
      timeOfDay: _time.round(),
    );
    context.read<AppState>().setRecommendations(results);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7F3EC),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 13, 18, 20),
            child: SizedBox(
              height: MediaQuery.of(sheetContext).size.height * .72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD8D0C4),
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                  ),
                  const SizedBox(height: 19),
                  const Text(
                    'بصمتك العطرية',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'هذه أقرب التركيبات إلى اختياراتك، مع توضيح سبب كل ترشيح.',
                    style: TextStyle(color: Color(0xFF77736C), fontSize: 11),
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: ListView.separated(
                      itemCount: results.length.clamp(0, 5).toInt(),
                      separatorBuilder: (_, index) =>
                          const SizedBox(height: 9),
                      itemBuilder: (context, index) {
                        final result = results[index];
                        return _RecommendationTile(
                          result: result,
                          rank: index + 1,
                          onTap: () {
                            Navigator.of(sheetContext).pop();
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => PerfumeDetailScreen(
                                  perfume: result.perfume,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  const Text(
                    'النتائج مبنية على اختياراتك الصريحة، وليست تحليلاً للشخصية أو للوجه.',
                    style: TextStyle(fontSize: 10, color: Color(0xFF8C857B)),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 23, 20, 30),
      children: [
        const Text(
          'اختبار الذوق العطري',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF272A25),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'اختر اللحظات والروائح التي تفضّلها. سنحوّل اختياراتك إلى ملف عطري واضح.',
          style: TextStyle(
            color: Color(0xFF77736C),
            fontSize: 12,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 19),
        Row(
          children: [
            const Icon(Icons.auto_awesome_rounded,
                color: Color(0xFFAA855C), size: 17),
            const SizedBox(width: 7),
            Text(
              'ما الروائح التي تجذبك؟ (' +
                  _answers.length.toString() +
                  '/' +
                  scentMoments.length.toString() +
                  ')',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...scentMoments.map((moment) {
          final value = _answers[moment.id] ?? 0;
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFECE5DA)),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1E9DC),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        moment.symbol,
                        style: const TextStyle(
                          color: Color(0xFF99734D),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            moment.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            moment.description,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF858078),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  runSpacing: 6,
                  children: [
                    _VoteChip(
                      label: 'أحبها',
                      icon: Icons.favorite_rounded,
                      selected: value == 1,
                      onTap: () => setState(() => _answers[moment.id] = 1),
                    ),
                    _VoteChip(
                      label: 'محايد',
                      icon: Icons.remove_rounded,
                      selected: value == 0 && _answers.containsKey(moment.id),
                      onTap: () => setState(() => _answers[moment.id] = 0),
                    ),
                    _VoteChip(
                      label: 'لا أفضلها',
                      icon: Icons.close_rounded,
                      selected: value == -1,
                      onTap: () => setState(() => _answers[moment.id] = -1),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 10),
        const Text(
          'اضبط شخصية العطر',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        _PreferenceSlider(
          title: 'الدفء',
          left: 'منعش وبارد',
          right: 'دافئ ومريح',
          value: _warmth,
          onChanged: (value) => setState(() => _warmth = value),
        ),
        _PreferenceSlider(
          title: 'قوة الحضور',
          left: 'ناعم وقريب',
          right: 'قوي وملحوظ',
          value: _projection,
          onChanged: (value) => setState(() => _projection = value),
        ),
        _PreferenceSlider(
          title: 'وقت الاستخدام',
          left: 'نهار',
          right: 'مساء',
          value: _time,
          onChanged: (value) => setState(() => _time = value),
        ),
        const SizedBox(height: 13),
        FilledButton.icon(
          onPressed: _showRecommendations,
          icon: const Icon(Icons.auto_awesome_rounded),
          label: const Text('حلّل اختياراتي واعرض العطور المناسبة'),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF28302A),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() {
            _answers.clear();
            _warmth = 50;
            _projection = 50;
            _time = 50;
          }),
          child: const Text('إعادة ضبط الاختبار'),
        ),
      ],
    );
  }
}

class _VoteChip extends StatelessWidget {
  const _VoteChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: Icon(
        icon,
        size: 13,
        color: selected ? Colors.white : const Color(0xFF77736C),
      ),
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFF39433C),
      backgroundColor: const Color(0xFFF4F0E9),
      side: BorderSide.none,
      labelStyle: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: selected ? Colors.white : const Color(0xFF716B63),
      ),
    );
  }
}

class _PreferenceSlider extends StatelessWidget {
  const _PreferenceSlider({
    required this.title,
    required this.left,
    required this.right,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String left;
  final String right;
  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(13, 12, 13, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFECE5DA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
          ),
          Slider(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF9B7954),
            inactiveColor: const Color(0xFFE7DED1),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(left,
                  style: const TextStyle(
                      fontSize: 10, color: Color(0xFF888177))),
              Text(right,
                  style: const TextStyle(
                      fontSize: 10, color: Color(0xFF888177))),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecommendationTile extends StatelessWidget {
  const _RecommendationTile({
    required this.result,
    required this.rank,
    required this.onTap,
  });

  final Recommendation result;
  final int rank;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Perfume perfume = result.perfume;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              SizedBox(
                width: 64,
                height: 78,
                child: PerfumeVisual(
                  colorValue: perfume.accentValue,
                  monogram: perfume.name.substring(0, 1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      rank.toString() + '. ' + perfume.name,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      perfume.brand,
                      style: const TextStyle(
                        color: Color(0xFF9B7954),
                        fontSize: 9,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      result.reasons.join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.4,
                        color: Color(0xFF77736C),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Column(
                children: [
                  Text(
                    result.score.toString() + '%',
                    style: const TextStyle(
                      color: Color(0xFF92704C),
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  const Text('توافق', style: TextStyle(fontSize: 9)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
