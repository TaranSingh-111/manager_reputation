import 'package:flutter/material.dart';
import 'package:manager_reputation/constants.dart';
import 'package:fl_chart/fl_chart.dart';

class TrajectoryChart extends StatelessWidget {
  const TrajectoryChart({super.key});

  int _xIndex(String label) => kXLabels.indexOf(label);

  List<LineChartBarData> _buildLines() {
    return kSeries.map((series) {
      return LineChartBarData(
        isCurved: true,
        curveSmoothness: 0.35,
        color: series.color,
        barWidth: 3,
        isStrokeCapRound: true,
        dotData: FlDotData(
            show: true,
          checkToShowDot: (spot, barData) {
            return kAnnotations.any(
                  (a) =>
              _xIndex(a.xLabel).toDouble() == spot.x &&
                  a.y == spot.y,
            );
          },

          getDotPainter: (spot, percent, barData, index) {
            return FlDotSquarePainter(
              size: 10,
              color: const Color(0xFFFF5C8A),
              strokeWidth: 2,
              strokeColor: const Color(0xFF5B2333),
            );
          },
        ),
        belowBarData: BarAreaData(show: false),
        spots: List.generate(
          series.points.length,
              (i) => FlSpot(i.toDouble(), series.points[i].value),
        ),
      );
    }).toList();
  }

  List<ShowingTooltipIndicators> _buildAnnotations() {
    return kAnnotations.map((a) {
      return ShowingTooltipIndicators([
        LineBarSpot(
          _buildLines()[0],
          0,
          FlSpot(_xIndex(a.xLabel).toDouble(), a.y),
        )
      ]);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 420,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                LineChart(
                  LineChartData(
                    minY: 25,
                    maxY: 100,
                    gridData: FlGridData(
                      show: true,
                      horizontalInterval: 25,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (_) {
                        return FlLine(
                          color: Colors.white.withOpacity(0.08),
                          strokeWidth: 1,
                        );
                      },
                    ),

                    borderData: FlBorderData(
                      show: true,
                      border: Border(
                        left: BorderSide(
                          color: Colors.white.withOpacity(0.15),
                          width: 1,
                        ),
                        bottom: BorderSide(
                          color: Colors.white.withOpacity(0.15),
                          width: 1,
                        ),
                      ),
                    ),

                    titlesData: FlTitlesData(
                      topTitles: const AxisTitles(),
                      rightTitles: const AxisTitles(),

                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          interval: 25,
                          reservedSize: 28,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              value.toInt().toString(),
                              style: const TextStyle(
                                color: kSubText,
                                fontSize: 11,
                              ),
                            );
                          },
                        ),
                      ),

                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 26,
                          interval: 1,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();

                            if (index < 0 || index >= kXLabels.length) {
                              return const SizedBox();
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                kXLabels[index],
                                style: const TextStyle(
                                  color: kSubText,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    lineBarsData: _buildLines(),

                    extraLinesData: ExtraLinesData(
                      extraLinesOnTop: true,
                    ),

                    showingTooltipIndicators: _buildAnnotations(),

                    lineTouchData: LineTouchData(
                      enabled: true,
                      touchTooltipData: LineTouchTooltipData(
                        tooltipBorderRadius: BorderRadius.circular(12),
                        getTooltipColor: (_) => const Color(0xFF1A2F4A),
                        tooltipPadding: const EdgeInsets.all(10),
                        getTooltipItems: (spots) {
                          return spots.map((spot) {
                            return LineTooltipItem(
                              '${spot.y.toStringAsFixed(0)}',
                              const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          }).toList();
                        },
                      ),
                    ),
                  ),
                ),

                ...kAnnotations.map((a) {
                  return Positioned(
                    left: _xIndex(a.xLabel) * 45,
                    top: 260 - a.y * 2,
                    child: Column(
                      children: [
                        Text(
                          a.label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),

                        Text(
                          a.delta,
                          style: TextStyle(
                            color: a.delta.startsWith('+')
                                ? Colors.greenAccent
                                : Colors.redAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ]
            ),
          ),
        ],
      ),
    );
  }
}