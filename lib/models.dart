import 'package:flutter/material.dart';

class ComponentScore {
  final String label;
  final int score;
  final Color color;
  final String recent;

  const ComponentScore({
    required this.label,
    required this.score,
    required this.color,
    required this.recent,
  });
}

class TrajectoryPoint {
  final String label;
  final double value;
  const TrajectoryPoint(this.label, this.value);
}

class TrajectorySeries {
  final String label;
  final Color color;
  final List<TrajectoryPoint> points;
  const TrajectorySeries(this.label, this.color, this.points);
}

class Annotation {
  final String label;
  final String xLabel;
  final double y;
  final String delta;
  const Annotation(this.label, this.xLabel, this.y, this.delta);
}