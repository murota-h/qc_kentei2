import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ReliabilityChart extends StatefulWidget {
  const ReliabilityChart({super.key});

  @override
  State<ReliabilityChart> createState() => _ReliabilityChartState();
}

class _ReliabilityChartState extends State<ReliabilityChart> {
  double _lambda = 0.005;

  double get _mttf => 1 / _lambda;

  List<FlSpot> _buildR() {
    final spots = <FlSpot>[];
    final tMax = _mttf * 3;
    for (int i = 0; i <= 100; i++) {
      final t = i * tMax / 100;
      spots.add(FlSpot(t, exp(-_lambda * t)));
    }
    return spots;
  }

  List<FlSpot> _buildF() {
    final spots = <FlSpot>[];
    final tMax = _mttf * 3;
    for (int i = 0; i <= 100; i++) {
      final t = i * tMax / 100;
      spots.add(FlSpot(t, 1 - exp(-_lambda * t)));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final rSpots = _buildR();
    final fSpots = _buildF();
    final tMax = _mttf * 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: tMax,
              minY: 0,
              maxY: 1.05,
              gridData: FlGridData(
                show: true,
                getDrawingHorizontalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
                getDrawingVerticalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
              ),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: rSpots,
                  isCurved: true,
                  color: AppTheme.success,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: AppTheme.success.withAlpha(30),
                  ),
                ),
                LineChartBarData(
                  spots: fSpots,
                  isCurved: true,
                  color: AppTheme.danger,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                  dashArray: [6, 4],
                ),
                // MTTF縦線
                LineChartBarData(
                  spots: [FlSpot(_mttf, 0), FlSpot(_mttf, 1)],
                  isCurved: false,
                  color: Colors.grey,
                  barWidth: 1,
                  dotData: const FlDotData(show: false),
                  dashArray: [4, 4],
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _legendItem(AppTheme.success, 'R(t)：信頼度関数'),
            const SizedBox(width: 16),
            _legendItem(AppTheme.danger, 'F(t)：不信頼度関数'),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _metric('故障率 λ', _lambda.toStringAsExponential(2)),
              _metric('MTTF = 1/λ', '${_mttf.toStringAsFixed(0)}時間'),
              _metric('R(MTTF)', exp(-1).toStringAsFixed(3)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const SizedBox(width: 80, child: Text('故障率 λ', style: TextStyle(fontSize: 12))),
            Expanded(
              child: Slider(
                value: _lambda,
                min: 0.001,
                max: 0.02,
                divisions: 190,
                onChanged: (v) => setState(() => _lambda = v),
              ),
            ),
            SizedBox(
              width: 60,
              child: Text(_lambda.toStringAsExponential(2),
                  style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 16, height: 2, color: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _metric(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
