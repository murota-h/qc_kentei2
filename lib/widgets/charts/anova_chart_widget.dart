import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AnovaChartWidget extends StatefulWidget {
  const AnovaChartWidget({super.key});

  @override
  State<AnovaChartWidget> createState() => _AnovaChartWidgetState();
}

class _AnovaChartWidgetState extends State<AnovaChartWidget> {
  int _levels = 3;
  int _repPerLevel = 4;
  double _effectSize = 3.0; // 水準間の差の大きさ

  final _rng = Random(42);

  List<List<double>> _generateData() {
    final means = List.generate(_levels, (i) => 50.0 + (i - _levels / 2 + 0.5) * _effectSize);
    return List.generate(_levels, (i) {
      return List.generate(_repPerLevel, (_) {
        final u1 = max(1e-10, _rng.nextDouble());
        final u2 = _rng.nextDouble();
        final z = sqrt(-2 * log(u1)) * cos(2 * pi * u2);
        return means[i] + z * 2.0;
      });
    });
  }

  Map<String, double> _anova(List<List<double>> data) {
    final n = data.fold(0, (s, g) => s + g.length);
    final a = data.length;
    final grandMean = data.expand((g) => g).reduce((a, b) => a + b) / n;

    double sa = 0;
    double se = 0;
    for (final group in data) {
      final gMean = group.reduce((a, b) => a + b) / group.length;
      sa += group.length * pow(gMean - grandMean, 2);
      se += group.map((x) => pow(x - gMean, 2)).reduce((a, b) => a + b);
    }

    final phiA = a - 1;
    final phiE = n - a;
    final va = sa / phiA;
    final ve = se / phiE;
    final f0 = va / ve;

    return {'SA': sa, 'Se': se, 'phiA': phiA.toDouble(), 'phiE': phiE.toDouble(), 'VA': va, 'Ve': ve, 'F0': f0};
  }

  @override
  Widget build(BuildContext context) {
    final data = _generateData();
    final stats = _anova(data);
    final colors = [AppTheme.primary, AppTheme.success, AppTheme.warning, AppTheme.danger, Colors.purple];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 60,
              minY: 40,
              gridData: FlGridData(
                show: true,
                getDrawingHorizontalLine: (_) =>
                    FlLine(color: Colors.grey[200]!, strokeWidth: 0.5),
              ),
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (v, _) => Text(
                      'A${v.toInt() + 1}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ),
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              barGroups: data.asMap().entries.map((entry) {
                final i = entry.key;
                final group = entry.value;
                final mean = group.reduce((a, b) => a + b) / group.length;
                return BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: mean,
                      fromY: 40,
                      color: colors[i % colors.length],
                      width: 28,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // ANOVA表
        _anovaTable(stats),
        const SizedBox(height: 8),
        _intSlider('水準数 a', _levels, 2, 5, (v) => setState(() => _levels = v)),
        _intSlider('繰返し数 n', _repPerLevel, 2, 8, (v) => setState(() => _repPerLevel = v)),
        _slider('効果の大きさ', _effectSize, 0, 8, (v) => setState(() => _effectSize = v)),
      ],
    );
  }

  Widget _anovaTable(Map<String, double> s) {
    final f0 = s['F0']!;
    final isSignificant = f0 > 4.0;
    final f0Label = '${f0.toStringAsFixed(2)}${isSignificant ? ' ✓' : ''}';

    return Table(
      border: TableBorder.all(color: Colors.grey[300]!, width: 0.5),
      columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(2), 2: FlexColumnWidth(1.5), 3: FlexColumnWidth(1.5), 4: FlexColumnWidth(1.5)},
      children: [
        _tableRow(['要因', '変動 S', '自由度', '分散 V', 'F値'], isHeader: true),
        _tableRow(['因子A', s['SA']!.toStringAsFixed(1), s['phiA']!.toInt().toString(), s['VA']!.toStringAsFixed(2), f0Label]),
        _tableRow(['誤差e', s['Se']!.toStringAsFixed(1), s['phiE']!.toInt().toString(), s['Ve']!.toStringAsFixed(2), '−']),
      ],
    );
  }

  TableRow _tableRow(List<String> cells, {bool isHeader = false}) {
    return TableRow(
      decoration: isHeader ? const BoxDecoration(color: AppTheme.surface) : null,
      children: cells
          .map((c) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Text(c,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: isHeader ? FontWeight.bold : FontWeight.normal)),
              ))
          .toList(),
    );
  }

  Widget _intSlider(String label, int value, int min, int max, ValueChanged<int> onChanged) {
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(fontSize: 12))),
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
