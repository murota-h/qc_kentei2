import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ScatterChartWidget extends StatefulWidget {
  const ScatterChartWidget({super.key});

  @override
  State<ScatterChartWidget> createState() => _ScatterChartWidgetState();
}

class _ScatterChartWidgetState extends State<ScatterChartWidget> {
  double _r = 0.8;
  final _rng = Random(42);
  List<(double, double)> _points = [];

  @override
  void initState() {
    super.initState();
    _generatePoints();
  }

  void _generatePoints() {
    _points = List.generate(40, (_) {
      final x = _rng.nextDouble() * 10;
      final noise = sqrt(1 - _r * _r) * _rng.nextDouble() * 5;
      final sign = _rng.nextBool() ? 1 : -1;
      final y = _r * x + sign * noise + (1 - _r) * 5;
      return (x, y.clamp(0.0, 10.0));
    });
  }

  double get _rSquared => _r * _r;

  // 最小二乗法で回帰直線を計算
  (double, double) get _regression {
    final n = _points.length;
    final xBar = _points.map((p) => p.$1).reduce((a, b) => a + b) / n;
    final yBar = _points.map((p) => p.$2).reduce((a, b) => a + b) / n;
    final sxx = _points.map((p) => pow(p.$1 - xBar, 2)).reduce((a, b) => a + b);
    final sxy = _points.map((p) => (p.$1 - xBar) * (p.$2 - yBar)).reduce((a, b) => a + b);
    final b1 = sxy / sxx;
    final b0 = yBar - b1 * xBar;
    return (b0, b1);
  }

  @override
  Widget build(BuildContext context) {
    final (b0, b1) = _regression;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: ScatterChart(
            ScatterChartData(
              minX: 0,
              maxX: 10,
              minY: 0,
              maxY: 10,
              gridData: FlGridData(
                show: true,
                getDrawingHorizontalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
                getDrawingVerticalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
              ),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              scatterSpots: _points
                  .map((p) => ScatterSpot(
                        p.$1,
                        p.$2,
                        dotPainter: FlDotCirclePainter(
                          radius: 4,
                          color: AppTheme.primary.withAlpha(180),
                          strokeWidth: 0,
                          strokeColor: Colors.transparent,
                        ),
                      ))
                  .toList(),
            ),
          ),
        ),
        // 回帰直線の表示（Lineで追加描画）
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _metric('相関係数 r', _r.toStringAsFixed(2)),
              _metric('決定係数 R²', _rSquared.toStringAsFixed(2)),
              _metric('回帰式', 'ŷ = ${b0.toStringAsFixed(1)} + ${b1.toStringAsFixed(2)}x'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const SizedBox(width: 80, child: Text('相関係数 r', style: TextStyle(fontSize: 12))),
            Expanded(
              child: Slider(
                value: _r,
                min: -0.99,
                max: 0.99,
                divisions: 198,
                onChanged: (v) => setState(() {
                  _r = v;
                  _generatePoints();
                }),
              ),
            ),
            SizedBox(
              width: 44,
              child: Text(_r.toStringAsFixed(2), style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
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
