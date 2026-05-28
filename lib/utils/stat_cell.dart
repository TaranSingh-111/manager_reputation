import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants.dart';
import '../models.dart';

class StatCell extends StatelessWidget {
  final ComponentScore score;

  const StatCell(this.score, {super.key});

  @override
  Widget build(BuildContext context) {
    final isPositiveTrend = score.score > 75;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: kCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${score.label} · ${score.score}',
                style: GoogleFonts.manrope(
                  color: score.color,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
              Icon(
                isPositiveTrend ? Icons.arrow_outward : Icons.arrow_forward,
                color: score.color.withOpacity(0.7),
                size: 18,
              ),
            ],
          ),
          const Spacer(),
          Text(
            '${score.recent} (30d)',
            style: const TextStyle(
              color: kSubText,
              fontSize: 13,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }
}