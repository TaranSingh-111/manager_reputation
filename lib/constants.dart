import 'models.dart';
import 'package:flutter/material.dart';


final List<ComponentScore> kComponentScores = [
  ComponentScore(label: 'MEDIA', score: 72, color: const Color(0xFFFFB547), recent: '+5 · +8 · 0 · +3'),
  ComponentScore(label: 'FANS', score: 84, color: const Color(0xFF4ADE80), recent: '+5 · +8 · 0 · +3'),
  ComponentScore(label: 'BOARD', score: 76, color: Colors.white, recent: '+5 · +8 · 0 · +3'),
  ComponentScore(label: 'PEERS', score: 81, color: const Color(0xFFFF4D7E), recent: '+5 · +8 · 0 · +3'),
];

final List<TrajectorySeries> kSeries = [
  TrajectorySeries('Overall', Colors.white, [
    TrajectoryPoint('Apr24', 60), TrajectoryPoint('Aug24', 65),
    TrajectoryPoint('Dec24', 68), TrajectoryPoint('Apr25', 70),
    TrajectoryPoint('Aug25', 72), TrajectoryPoint('Dec25', 75),
    TrajectoryPoint('Apr26', 78),
  ]),
  TrajectorySeries('Media', const Color(0xFFFFB547), [
    TrajectoryPoint('Apr24', 55), TrajectoryPoint('Aug24', 75),
    TrajectoryPoint('Dec24', 45), TrajectoryPoint('Apr25', 80),
    TrajectoryPoint('Aug25', 50), TrajectoryPoint('Dec25', 78),
    TrajectoryPoint('Apr26', 72),
  ]),
  TrajectorySeries('Fans', const Color(0xFF4ADE80), [
    TrajectoryPoint('Apr24', 65), TrajectoryPoint('Aug24', 70),
    TrajectoryPoint('Dec24', 75), TrajectoryPoint('Apr25', 78),
    TrajectoryPoint('Aug25', 80), TrajectoryPoint('Dec25', 82),
    TrajectoryPoint('Apr26', 84),
  ]),
  TrajectorySeries('Board', const Color(0xFF38BDF8), [
    TrajectoryPoint('Apr24', 60), TrajectoryPoint('Aug24', 62),
    TrajectoryPoint('Dec24', 65), TrajectoryPoint('Apr25', 68),
    TrajectoryPoint('Aug25', 70), TrajectoryPoint('Dec25', 73),
    TrajectoryPoint('Apr26', 76),
  ]),
];

final List<Annotation> kAnnotations = [
  Annotation('Ranji 2024', 'Apr24', 60, '+6'),
  Annotation('Loss vs CSK', 'Dec24', 45, '-4'),
  Annotation('IPL 2025\n(lost final)', 'Aug25', 50, '-3'),
  Annotation('Captaincy', 'Dec25', 75, '+8'),
  Annotation('IPL 2026', 'Apr26', 78, '+14'),
];

const kXLabels = ['Apr24', 'Aug24', 'Dec24', 'Apr25', 'Aug25', 'Dec25', 'Apr26'];


const kBg = Color(0xFF0D1B2A);
const kCard = Color(0xFF112233);
const kCardBorder = Color(0xFF1E3A5F);
const kCyan = Color(0xFF00E5FF);
const kSubText = Color(0x99FFFFFF);