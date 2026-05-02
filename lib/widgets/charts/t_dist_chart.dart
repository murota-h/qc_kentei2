import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../utils/stats.dart';

class TDistChart extends StatefulWidget {
  const TDistChart({super.key});

  @override
  State<TDistChart> createState() => _TDistChartState();
}

class _TDistChartState extends State<TDistChart> {
  int _n = 10;
  double _alpha = 0.05;
  bool _twoSided = true;

  int get _df => _n - 1;

  // t臨界値の近似（Behrens-Fisher近似）
  double _tCritical(int df, double alpha, bool twoSided) {
    final p = twoSided ? alpha / 2 : alpha;
    // 正規近似（大自由度）からの調整
    return _tQuantile(df, 1 - p);
  }

  double _tQuantile(int df, double p) {
    // 簡易近似：Cornish-Fisher展開
    final z = _normalQuantile(p);
    final g1 = (z * z * z + z) / (4 * df);
    final g2 = (5 * z * z * z * z * z + 16 * z * z * z + 3 * z) / (96 * df * df);
    return z + g1 + g2;
  }

  double _normalQuantile(double p) {
    if (p <= 0) return -10;
    if (p >= 1) return 10;
    // 合理近似
    final q = p - 0.5;
    if (q.abs() <= 0.425) {
      final r = 0.180625 - q * q;
      return q * (((2509.0809287301226727 * r + 33430.575583588128105) * r +
                  67265.770927008700853) *
              r /
              (((r * 5226.495278852854561 + 28729.085735721942674) * r +
                      39307.89580009271061) *
                  r +
                  10000));
    }
    final r = sqrt(-log(p < 0.5 ? p : 1 - p));
    final v = (((r - 1.6) * -0.140543331 + 1.0) * (r - 1.6) - 2.4) * -0.1 / r + 1;
    return p < 0.5 ? -v : v;
  }

  List<FlSpot> _buildCurve() {
    final spots = <FlSpot>[];
    const range = 4.5;
    const steps = 200;
    for (int i = 0; i <= steps; i++) {
      final x = -range + i * (2 * range / steps);
      final y = Stats.tPDF(x, _df);
      spots.add(FlSpot(x, y));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final spots = _buildCurve();
    final tcrit = _tCritical(_df, _alpha, _twoSided);
    final maxY = Stats.tPDF(0, _df) * 1.15;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: -4.5,
              maxX: 4.5,
              minY: 0,
              maxY: maxY,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  color: AppTheme.primary,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: AppTheme.primary.withAlpha(30),
                  ),
                ),
                _vLine(tcrit, AppTheme.danger),
                if (_twoSided) _vLine(-tcrit, AppTheme.danger),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _metric('自由度 φ', '$_df'),
              _metric('有意水準 α', '${(_alpha * 100).toStringAsFixed(0)}%'),
              _metric('棄却限界値', '±${tcrit.toStringAsFixed(3)}'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const SizedBox(width: 80, child: Text('サンプル n', style: TextStyle(fontSize: 12))),
            Expanded(
              child: Slider(
                value: _n.toDouble(),
                min: 3,
                max: 30,
                divisions: 27,
                onChanged: (v) => setState(() => _n = v.round()),
              ),
            ),
            SizedBox(width: 36, child: Text('n=$_n', style: const TextStyle(fontSize: 12))),
          ],
        ),
        Row(
          children: [
            const SizedBox(width: 80, child: Text('有意水準', style: TextStyle(fontSize: 12))),
            ChoiceChip(
              label: const Text('5%'),
              selected: _alpha == 0.05,
              onSelected: (_) => setState(() => _alpha = 0.05),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: const Text('1%'),
              selected: _alpha == 0.01,
              onSelected: (_) => setState(() => _alpha = 0.01),
            ),
            const Spacer(),
            ChoiceChip(
              label: const Text('両側'),
              selected: _twoSided,
              onSelected: (_) => setState(() => _twoSided = true),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: const Text('片側'),
              selected: !_twoSided,
              onSelected: (_) => setState(() => _twoSided = false),
            ),
          ],
        ),
      ],
    );
  }

  LineChartBarData _vLine(double x, Color color) {
    return LineChartBarData(
      spots: [FlSpot(x, 0), FlSpot(x, Stats.tPDF(0, _df) * 1.05)],
      isCurved: false,
      color: color,
      barWidth: 2,
      dotData: const FlDotData(show: false),
      dashArray: [6, 4],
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
