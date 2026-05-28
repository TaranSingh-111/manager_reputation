import 'package:flutter/material.dart';
import 'package:manager_reputation/utils/section_header.dart';
import '../constants.dart';
import 'package:google_fonts/google_fonts.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        border: Border(bottom: BorderSide(color: kCardBorder)),
      ),
      child: Column(
        children: [
          const SectionHeader(
            'REPUTATION HISTORY · 24 MONTHS',

          ),
          const SizedBox(height: 12,),
          Text(
            'CURRENT 78/100 · EXPERIENCED COACH · MAR 24, 2026',
            style: GoogleFonts.manrope(color: kCyan, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 0.6),
          ),
          const SizedBox(height: 10),
          Container(
            width: 100,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF0F4C2A),
              border: Border.all(color: const Color(0xFF4ADE80), width: 1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Row(
              children: [
                Icon(Icons.arrow_upward, color: Color(0xFF4ADE80), size: 12),
                SizedBox(width: 3),
                Text(
                  '12 SEASON',
                  style: TextStyle(
                    color: Color(0xFF4ADE80),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}