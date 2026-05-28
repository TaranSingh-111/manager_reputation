import 'package:flutter/material.dart';
import '../constants.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        border: Border(top: BorderSide(color: kCardBorder)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: ActionButton(
              label: 'OPEN PRESS HISTORY',
              icon: Icons.show_chart,
              bgcolor: kCyan.withOpacity(0.15),
              textColor: kCyan,
              border: kCyan,
              onTap: () {},
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: ActionButton(
                label: 'EXPORT TRAJECTORY',
                bgcolor: Colors.transparent,
                border: kCyan,
                textColor: kCyan,
                onTap: () {}),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: ActionButton(
                label: 'ARCHIVE',
                bgcolor: Colors.transparent,
                border: Colors.white,
                textColor: Colors.white,
                onTap: () {}),
          ),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color bgcolor;
  final Color textColor;
  final Color border;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    required this.label,
    required this.bgcolor,
    required this.border,
    required this.textColor,
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 10),
        decoration: BoxDecoration(
          color: bgcolor,
          border: Border.all(
            color: border,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: kCyan, size: 14),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}