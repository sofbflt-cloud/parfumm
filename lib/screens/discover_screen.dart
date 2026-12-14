import 'package:flutter/material.dart';

import '../data/perfumes.dart';
import '../data/scent_knowledge.dart';
import '../models/perfume.dart';
import '../widgets/perfume_card.dart';
import '../widgets/perfume_visual.dart';
import 'perfume_detail_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _family;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openPerfume(Perfume perfume) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PerfumeDetailScreen(perfume: perfume),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = perfumes.where((perfume) {
      final query = _query.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          perfume.name.toLowerCase().contains(query) ||
          perfume.brand.toLowerCase().contains(query) ||
          perfume.allNotes.any((note) => note.toLowerCase().contains(query));
      final matchesFamily =
          _family == null || (perfume.profile[_family!] ?? 0) >= .25;
      return matchesQuery && matchesFamily;
    }).toList();

    final featured = perfumes.first;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF262B27),
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.spa_rounded,
                color: Color(0xFFD6B58A),
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PARFUMM',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.2,
                    fontSize: 14,
                  ),
                ),
                Text(
                  'اكتشف الرائحة التي تشبهك',
                  style: TextStyle(color: Color(0xFF858078), fontSize: 10),
                ),
              ],
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFEDE6DA),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Icon(Icons.tune_rounded, size: 18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        const Text(
          'الرائحة ليست مجرد عطر،',
          style: TextStyle(
            fontSize: 25,
            height: 1.25,
            fontWeight: FontWeight.w300,
            color: Color(0xFF33342F),
          ),
        ),
        const Text(
          'إنها انطباعك الأول.',
          style: TextStyle(
            fontSize: 27,
            height: 1.25,
            fontWeight: FontWeight.w800,
            color: Color(0xFF242722),
          ),
        ),
        const SizedBox(height: 18),
        _FeaturedCard(perfume: featured, onTap: () => _openPerfume(featured)),
        const SizedBox(height: 22),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: 'ابحث باسم العطر أو الماركة أو النوتة',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(17),
              borderSide: const BorderSide(color: Color(0xFFECE5DA)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(17),
              borderSide: const BorderSide(color: Color(0xFFECE5DA)),
            ),
          ),
        ),
        const SizedBox(height: 19),
        const Text(
          'تصفّح حسب العائلة العطرية',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 11),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FamilyChip(
                label: 'الكل',
                selected: _family == null,
                color: const Color(0xFF3D463F),
                onTap: () => setState(() => _family = null),
              ),
              ...scentFamilies.map(
                (family) => _FamilyChip(
                  label: family.label,
                  selected: _family == family.id,
                  color: Color(family.colorValue),
                  onTap: () => setState(() => _family = family.id),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 19),
        Row(
          children: [
            const Text(
              'روائح تستحق الاكتشاف',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            Text(
              filtered.length.toString() + ' عطور',
              style: const TextStyle(color: Color(0xFF8A857D), fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 35),
            child: Center(
              child: Text(
                'لا توجد نتائج مطابقة. جرّب بحثاً أو عائلة أخرى.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...filtered.map(
            (perfume) => PerfumeCard(
              perfume: perfume,
              onTap: () => _openPerfume(perfume),
            ),
          ),
        const SizedBox(height: 8),
        const Text(
          'ملاحظة: العطور المعروضة حالياً بيانات تجريبية لتوضيح تجربة التطبيق.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Color(0xFF979188), fontSize: 10),
        ),
      ],
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.perfume, required this.onTap});

  final Perfume perfume;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF252A26),
      borderRadius: BorderRadius.circular(25),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(25),
        child: SizedBox(
          height: 180,
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(17, 17, 0, 17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'اختيار المحرّر',
                        style: TextStyle(
                          color: Color(0xFFD7B98F),
                          fontSize: 10,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        perfume.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        perfume.tagline,
                        maxLines: 2,
                        style: const TextStyle(
                          color: Color(0xFFD1CDC5),
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                      const Spacer(),
                      const Row(
                        children: [
                          Text(
                            'اكتشف التركيبة',
                            style: TextStyle(
                              color: Color(0xFFE0C7A5),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.arrow_back_rounded,
                            color: Color(0xFFE0C7A5),
                            size: 15,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 132,
                height: 180,
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: PerfumeVisual(
                    colorValue: perfume.accentValue,
                    monogram: perfume.name.substring(0, 1),
                    large: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FamilyChip extends StatelessWidget {
  const _FamilyChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 7),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: color.withOpacity(.17),
        backgroundColor: Colors.white,
        side: BorderSide(
          color: selected ? color : const Color(0xFFE9E2D7),
        ),
        labelStyle: TextStyle(
          color: selected ? color : const Color(0xFF77736C),
          fontSize: 11,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}
