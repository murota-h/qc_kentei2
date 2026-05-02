import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../utils/stats.dart';

class NormalDistChart extends StatefulWidget {
  const NormalDistChart({super.key});

  @override
  State<NormalDistChart> createState() => _NormalDistChartState();
}

class _NormalDistChartState extends State<NormalDistChart> {
  double _mu = 50;
  double _sigma = 10;

  List<FlSpot> _buildCurve() {
    final spots = <FlSpot>[];
    final start = _mu - 4 * _sigma;
    final end = _mu + 4 * _sigma;
    final step = (end - start) / 200;
    for (double x = start; x <= end; x += step) {
      spots.add(FlSpot(x, Stats.normalPDF(x, _mu, _sigma)));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final spots = _buildCurve();
    final maxY = Stats.normalPDF(_mu, _mu, _sigma) * 1.15;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: _mu - 4 * _sigma,
              maxX: _mu + 4 * _sigma,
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
                    color: AppTheme.primary.withAlpha(40),
                  ),
                ),
                // μ±1σ
                _vLine(_mu - _sigma, Colors.orange.withAlpha(180), maxY),
                _vLine(_mu + _sigma, Colors.orange.withAlpha(180), maxY),
                // μ±2σ
                _vLine(_mu - 2 * _sigma, Colors.blue.withAlpha(120), maxY),
                _vLine(_mu + 2 * _sigma, Colors.blue.withAlpha(120), maxY),
                // μ±3σ
                _vLine(_mu - 3 * _sigma, Colors.red.withAlpha(100), maxY),
                _vLine(_mu + 3 * _sigma, Colors.red.withAlpha(100), maxY),
              ],
            ),
          ),
        ),
        _legend(),
        const SizedBox(height: 12),
        _slider('平均 μ', _mu, 10, 90, (v) => setState(() => _mu = v)),
        _slider('標準偏差 σ', _sigma, 1, 20, (v) => setState(() => _sigma = v)),
      ],
    );
  }

  LineChartBarData _vLine(double x, Color color, double maxY) {
    return LineChartBarData(
      spots: [FlSpot(x, 0), FlSpot(x, maxY * 0.9)],
      isCurved: false,
      color: color,
      barWidth: 1.5,
      dotData: const FlDotData(show: false),
      dashArray: [4, 4],
    );
  }

  Widget _legend() {
    return Wrap(
      spacing: 12,
      children: [
        _legendItem(Colors.orange, 'μ±1σ  68.27%'),
        _legendItem(Colors.blue, 'μ±2σ  95.45%'),
        _legendItem(Colors.red, 'μ±3σ  99.73%'),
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

  Widget _slider(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(fontSize: 12))),
        Expanded(
          child: Slider(value: value, min: min, max: max, onChanged: onChanged),
        ),
        SizedBox(
          width: 44,
          child: Text(value.toStringAsFixed(1), style: const TextStyle(fontSize: 12)),
        ),
      ],
    );
  }
}
