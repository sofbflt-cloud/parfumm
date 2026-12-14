import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/perfume.dart';
import '../state/app_state.dart';
import 'perfume_visual.dart';

class PerfumeCard extends StatelessWidget {
  const PerfumeCard({
    required this.perfume,
    required this.onTap,
    super.key,
  });

  final Perfume perfume;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compared = context.select<AppState, bool>(
      (state) => state.isCompared(perfume.id),
    );

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFECE5DA)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              SizedBox(
                width: 98,
                height: 128,
                child: PerfumeVisual(
                  colorValue: perfume.accentValue,
                  monogram: perfume.name.substring(0, 1),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      perfume.brand,
                      style: const TextStyle(
                        color: Color(0xFF9B7C5C),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      perfume.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF242522),
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      perfume.tagline,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF77746D),
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        _MiniMetric(
                          icon: Icons.bolt_rounded,
                          value: perfume.intensity.toString() + '/5',
                        ),
                        const SizedBox(width: 12),
                        _MiniMetric(
                          icon: Icons.schedule_rounded,
                          value: '~' + perfume.longevityHours.toString() + 'س',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              IconButton(
                tooltip: compared ? 'إزالة من المقارنة' : 'أضف للمقارنة',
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
                  compared ? Icons.check_circle : Icons.add_circle_outline,
                  color: compared
                      ? const Color(0xFF8C704E)
                      : const Color(0xFF8E8B84),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: const Color(0xFF9B7C5C)),
        const SizedBox(width: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 10,
            color: Color(0xFF77746D),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
