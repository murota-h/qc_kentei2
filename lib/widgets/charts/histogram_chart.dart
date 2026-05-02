import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class HistogramChart extends StatefulWidget {
  const HistogramChart({super.key});

  @override
  State<HistogramChart> createState() => _HistogramChartState();
}

class _HistogramChartState extends State<HistogramChart> {
  double _mu = 50.0;
  double _sigma = 5.0;
  final _rng = Random(123);

  List<int> _buildHistogram() {
    const bins = 10;
    final counts = List.filled(bins, 0);
    final start = _mu - 3.5 * _sigma;
    final binWidth = 7 * _sigma / bins;

    for (int i = 0; i < 200; i++) {
      final u1 = max(1e-10, _rng.nextDouble());
      final u2 = _rng.nextDouble();
      final z = sqrt(-2 * log(u1)) * cos(2 * pi * u2);
      final x = _mu + z * _sigma;
      final bin = ((x - start) / binWidth).floor();
      if (bin >= 0 && bin < bins) counts[bin]++;
    }
    return counts;
  }

  @override
  Widget build(BuildContext context) {
    final counts = _buildHistogram();
    final maxCount = counts.reduce(max).toDouble();
    final start = _mu - 3.5 * _sigma;
    final binWidth = 7 * _sigma / 10;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 180,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceEvenly,
              maxY: maxCount * 1.2,
              minY: 0,
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 24,
                    getTitlesWidget: (v, _) {
                      final val = start + v * binWidth + binWidth / 2;
                      return Text(val.toStringAsFixed(0),
                          style: const TextStyle(fontSize: 9));
                    },
                    interval: 1,
                  ),
                ),
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              barGroups: counts.asMap().entries.map((e) {
                return BarChartGroupData(
                  x: e.key,
                  barRods: [
                    BarChartRodData(
                      toY: e.value.toDouble(),
                      color: AppTheme.primary.withAlpha(180),
                      width: 22,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _slider('平均 μ', _mu, 30, 70, (v) => setState(() => _mu = v)),
        _slider('標準偏差 σ', _sigma, 1, 15, (v) => setState(() => _sigma = v)),
      ],
    );
  }

  Widget _slider(String label, double value, double min, double max,
      ValueChanged<double> onChanged) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(fontSize: 12))),
        Expanded(child: Slider(value: value, min: min, max: max, onChanged: onChanged)),
        SizedBox(
            width: 44,
            child: Text(value.toStringAsFixed(1), style: const TextStyle(fontSize: 12))),
      ],
    );
  }
}
