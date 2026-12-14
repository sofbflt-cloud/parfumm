import 'package:flutter/material.dart';

class PerfumeVisual extends StatelessWidget {
  const PerfumeVisual({
    required this.colorValue,
    required this.monogram,
    this.large = false,
    super.key,
  });

  final int colorValue;
  final String monogram;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final accent = Color(colorValue);
    final bottleWidth = large ? 108.0 : 67.0;
    final bottleHeight = large ? 150.0 : 91.0;

    return Container(
      width: double.infinity,
      height: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(large ? 26 : 18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withOpacity(.82),
            accent.withOpacity(.42),
            const Color(0xFF242525),
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -34,
            right: -28,
            child: Container(
              width: large ? 150 : 90,
              height: large ? 150 : 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(.10),
              ),
            ),
          ),
          Positioned(
            bottom: -42,
            left: -24,
            child: Container(
              width: large ? 130 : 82,
              height: large ? 130 : 82,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(.14)),
              ),
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: large ? 29 : 20,
                height: large ? 17 : 11,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5B98D),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.18),
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              Container(
                width: large ? 42 : 28,
                height: large ? 13 : 9,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.48),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ),
              Container(
                width: bottleWidth,
                height: bottleHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(large ? 19 : 12),
                  border: Border.all(
                    color: Colors.white.withOpacity(.55),
                    width: 1.2,
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(.58),
                      accent.withOpacity(.68),
                      const Color(0xFF292725).withOpacity(.86),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.28),
                      blurRadius: large ? 24 : 13,
                      offset: const Offset(0, 11),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: large ? 12 : 8,
                      top: 10,
                      bottom: 10,
                      child: Container(
                        width: 3,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.28),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          monogram,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: large ? 25 : 16,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 2,
                          ),
                        ),
                        if (large) ...[
                          const SizedBox(height: 5),
                          Container(
                            width: 31,
                            height: 1,
                            color: Colors.white.withOpacity(.7),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'PARFUMM',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 7,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
