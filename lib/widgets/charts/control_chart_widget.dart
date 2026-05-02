import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ControlChartWidget extends StatefulWidget {
  const ControlChartWidget({super.key});

  @override
  State<ControlChartWidget> createState() => _ControlChartWidgetState();
}

class _ControlChartWidgetState extends State<ControlChartWidget> {
  double _processMu = 25.0;
  double _processSigma = 1.5;
  List<double> _data = [];
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _generateData();
  }

  void _generateData() {
    _data = List.generate(20, (_) {
      final u1 = _rng.nextDouble();
      final u2 = _rng.nextDouble();
      final z = sqrt(-2 * log(u1)) * cos(2 * pi * u2);
      return _processMu + z * _processSigma;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ucl = _processMu + 3 * _processSigma;
    final lcl = _processMu - 3 * _processSigma;

    final spots = _data
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: -0.5,
              maxX: 19.5,
              minY: lcl - _processSigma,
              maxY: ucl + _processSigma,
              gridData: const FlGridData(show: false),
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(show: false),
              lineBarsData: [
                // 測定値
                LineChartBarData(
                  spots: spots,
                  color: AppTheme.primary,
                  barWidth: 1.5,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, _, __, ___) {
                      final isAnomaly = spot.y > ucl || spot.y < lcl;
                      return FlDotCirclePainter(
                        radius: 3,
                        color: isAnomaly ? AppTheme.danger : AppTheme.primary,
                        strokeWidth: 0,
                        strokeColor: Colors.transparent,
                      );
                    },
                  ),
                ),
                _hLine(ucl, AppTheme.danger),
                _hLine(_processMu, Colors.green),
                _hLine(lcl, AppTheme.danger),
              ],
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _legendItem(AppTheme.danger, 'UCL/LCL'),
            const SizedBox(width: 12),
            _legendItem(Colors.green, 'CL（中心線）'),
            const SizedBox(width: 12),
            _legendItem(AppTheme.danger, '異常点', dot: true),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => setState(_generateData),
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('データ再生成'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
        _slider('工程平均 μ', _processMu, 20, 30, (v) {
          setState(() {
            _processMu = v;
            _generateData();
          });
        }),
        _slider('工程σ', _processSigma, 0.5, 3.0, (v) {
          setState(() {
            _processSigma = v;
            _generateData();
          });
        }),
      ],
    );
  }

  LineChartBarData _hLine(double y, Color color) {
    return LineChartBarData(
      spots: [FlSpot(-0.5, y), FlSpot(19.5, y)],
      isCurved: false,
      color: color,
      barWidth: 1.5,
      dotData: const FlDotData(show: false),
      dashArray: [6, 4],
    );
  }

  Widget _legendItem(Color color, String label, {bool dot = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        dot
            ? CircleAvatar(radius: 4, backgroundColor: color)
            : Container(width: 14, height: 2, color: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _slider(String label, double value, double min, double max, ValueChanged<double> onChanged) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(fontSize: 12))),
        Expanded(child: Slider(value: value, min: min, max: max, onChanged: onChanged)),
        SizedBox(width: 44, child: Text(value.toStringAsFixed(1), style: const TextStyle(fontSize: 12))),
      ],
    );
  }
}
