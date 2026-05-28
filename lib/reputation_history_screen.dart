import 'package:flutter/material.dart';
import 'constants.dart';
import 'utils/top_bar.dart';
import 'utils/bottom_bar.dart';
import 'utils/left_panel.dart';
import 'utils/right_panel.dart';

class ReputationHistoryScreen extends StatelessWidget {
  const ReputationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            const TopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: LayoutBuilder(
                  builder: (ctx, constraints) {
                    final isWide = constraints.maxWidth > 700;
                    return isWide
                        ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: constraints.maxWidth * 0.36,
                          child: const LeftPanel(),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(child: RightPanel()),
                      ],
                    )
                        : const Column(
                      children: [
                        LeftPanel(),
                        SizedBox(height: 12),
                        RightPanel(),
                      ],
                    );
                  },
                ),
              ),
            ),
            const BottomBar(),
          ],
        ),
      ),
    );
  }
}