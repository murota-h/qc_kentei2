import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../utils/stats.dart';

class OcCurveChart extends StatefulWidget {
  const OcCurveChart({super.key});

  @override
  State<OcCurveChart> createState() => _OcCurveChartState();
}

class _OcCurveChartState extends State<OcCurveChart> {
  int _n = 50;
  int _c = 1;

  List<FlSpot> _buildCurve() {
    final spots = <FlSpot>[];
    for (int i = 0; i <= 100; i++) {
      final p = i / 1000.0; // 0 to 0.1
      final lambda = _n * p;
      final lp = Stats.poissonCDF(lambda, _c);
      spots.add(FlSpot(p * 100, lp)); // x軸: % 表示
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final spots = _buildCurve();

    // AQL: α=5% → L(p)=95% → pを逆算（簡易）
    final aqlSpot = spots.lastWhere((s) => s.y >= 0.95, orElse: () => spots.first);
    final ltpdSpot = spots.firstWhere((s) => s.y <= 0.10, orElse: () => spots.last);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 220,
          child: LineChart(
            LineChartData(
              minX: 0,
              maxX: 10,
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
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 36,
                    interval: 0.25,
                    getTitlesWidget: (v, _) => Text(
                      '${(v * 100).toInt()}%',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 24,
                    interval: 2,
                    getTitlesWidget: (v, _) => Text(
                      '${v.toInt()}%',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  color: AppTheme.primary,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                ),
                // α=5%水平線
                LineChartBarData(
                  spots: const [FlSpot(0, 0.95), FlSpot(10, 0.95)],
                  isCurved: false,
                  color: AppTheme.success.withAlpha(160),
                  barWidth: 1,
                  dotData: const FlDotData(show: false),
                  dashArray: [6, 4],
                ),
                // β=10%水平線
                LineChartBarData(
                  spots: const [FlSpot(0, 0.10), FlSpot(10, 0.10)],
                  isCurved: false,
                  color: AppTheme.danger.withAlpha(160),
                  barWidth: 1,
                  dotData: const FlDotData(show: false),
                  dashArray: [6, 4],
                ),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _legendItem(AppTheme.success, 'α=5%（生産者リスク）'),
            const SizedBox(width: 12),
            _legendItem(AppTheme.danger, 'β=10%（消費者リスク）'),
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
              _metric('n（サンプル数）', '$_n'),
              _metric('c（合格判定個数）', '$_c'),
              _metric('AQL目安', '${aqlSpot.x.toStringAsFixed(1)}%'),
              _metric('LTPD目安', '${ltpdSpot.x.toStringAsFixed(1)}%'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _intSlider('サンプル数 n', _n, 5, 100, (v) => setState(() => _n = v)),
        _intSlider('合格判定数 c', _c, 0, 5, (v) => setState(() => _c = v)),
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

  Widget _intSlider(String label, int value, int min, int max, ValueChanged<int> onChanged) {
    return Row(
      children: [
        SizedBox(width: 90, child: Text(label, style: const TextStyle(fontSize: 12))),
        Expanded(
          child: Slider(
            value: value.toDouble(),
            min: min.toDouble(),
            max: max.toDouble(),
            divisions: max - min,
            onChanged: (v) => onChanged(v.round()),
          ),
        ),
        SizedBox(width: 36, child: Text('$value', style: const TextStyle(fontSize: 12))),
      ],
    );
  }
}
