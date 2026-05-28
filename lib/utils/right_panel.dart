import 'package:flutter/material.dart';
import '../constants.dart';
import 'trajectory_chart.dart';
import 'glass_card.dart';
import 'legend_dot.dart';
import 'section_header.dart';
import 'package:google_fonts/google_fonts.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader('TRAJECTORY · LAST 24 MONTHS'),
              const SizedBox(height: 48,),
              Row(
                children: [
                  Text("TRAJECTORY", style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                    color: kCyan,
                  ),),
                  Spacer(),

                  Wrap(
                    spacing: 10,
                    children: kSeries
                        .map((s) => LegendDot(s.label, s.color))
                        .toList(),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 340,
            child: TrajectoryChart(),
          ),
        ],
      ),
    );
  }
}