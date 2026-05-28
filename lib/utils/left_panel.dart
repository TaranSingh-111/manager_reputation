import 'package:flutter/material.dart';
import '../constants.dart';
import 'glass_card.dart';
import 'section_header.dart';
import 'stat_cell.dart';
import 'package:google_fonts/google_fonts.dart';

class LeftPanel extends StatelessWidget {
  const LeftPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader('COMPONENT SCORES'),
          const SizedBox(height: 20),
          Center(
            child: Column(
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'OVERALL · ',
                        style: GoogleFonts.manrope(
                          color: kCyan,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                      TextSpan(
                        text: '78',
                        style: TextStyle(
                          color: kCyan,
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'EXPERIENCED COACH',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.6,
            children: kComponentScores.map((s) => StatCell(s)).toList(),
          ),
        ],
      ),
    );
  }
}