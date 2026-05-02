import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../utils/stats.dart';

class CpkChartWidget extends StatefulWidget {
  const CpkChartWidget({super.key});

  @override
  State<CpkChartWidget> createState() => _CpkChartWidgetState();
}

class _CpkChartWidgetState extends State<CpkChartWidget> {
  double _su = 12.0;
  double _sl = 8.0;
  double _mu = 10.0;
  double _sigma = 0.6;

  double get _cp => (_su - _sl) / (6 * _sigma);
  double get _cpk => [(_su - _mu) / (3 * _sigma), (_mu - _sl) / (3 * _sigma)]
      .reduce((a, b) => a < b ? a : b);
  double get _ppm {
    final zu = (_su - _mu) / _sigma;
    final zl = (_mu - _sl) / _sigma;
    final upper = 1 - Stats.normalCDF(zu);
    final lower = Stats.normalCDF(-zl.abs());
    return (upper + lower) * 1e6;
  }

  List<FlSpot> _buildCurve() {
    final spots = <FlSpot>[];
    final start = _mu - 4.5 * _sigma;
    final end = _mu + 4.5 * _sigma;
    final step = (end - start) / 300;
    for (double x = start; x <= end; x += step) {
      spots.add(FlSpot(x, Stats.normalPDF(x, _mu, _sigma)));
    }
    return spots;
  }

  Color get _cpkColor {
    if (_cpk >= 1.33) return AppTheme.success;
    if (_cpk >= 1.00) return AppTheme.warning;
    return AppTheme.danger;
  }

  String get _cpkLabel {
    if (_cpk >= 1.67) return '非常に優秀';
    if (_cpk >= 1.33) return '十分（目標水準）';
    if (_cpk >= 1.00) return 'やや不足';
    if (_cpk >= 0.67) return '不足';
    return '深刻';
  }

  @override
  Widget build(BuildContext context) {
    final spots = _buildCurve();
    final maxY = Stats.normalPDF(_mu, _mu, _sigma) * 1.2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: _mu - 4.5 * _sigma,
              maxX: _mu + 4.5 * _sigma,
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
                _vLine(_su, AppTheme.danger),
                _vLine(_sl, AppTheme.danger),
                _vLine(_mu, AppTheme.success),
              ],
            ),
          ),
        ),
        // 指標表示
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _cpkColor.withAlpha(20),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: _cpkColor.withAlpha(80)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _metric('Cp', _cp.toStringAsFixed(2), AppTheme.primary),
              _metric('Cpk', _cpk.toStringAsFixed(2), _cpkColor),
              _metric('不良率', '${_ppm.toStringAsFixed(0)}ppm', _cpkColor),
              _metric('判定', _cpkLabel, _cpkColor),
            ],
          ),
        ),
        const SizedBox(height: 8),
        _slider('規格上限 SU', _su, _mu + 0.5, 20.0,
            (v) => setState(() => _su = v)),
        _slider('規格下限 SL', _sl, 0.0, _mu - 0.5,
            (v) => setState(() => _sl = v)),
        _slider('工程平均 μ', _mu, _sl + 0.1, _su - 0.1,
            (v) => setState(() => _mu = v)),
        _slider('工程σ', _sigma, 0.1, 2.0, (v) => setState(() => _sigma = v)),
      ],
    );
  }

  LineChartBarData _vLine(double x, Color color) {
    return LineChartBarData(
      spots: [FlSpot(x, 0), FlSpot(x, Stats.normalPDF(_mu, _mu, _sigma) * 1.1)],
      isCurved: false,
      color: color,
      barWidth: 2,
      dotData: const FlDotData(show: false),
      dashArray: [6, 4],
    );
  }

  Widget _metric(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        Text(value,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _slider(String label, double value, double min, double max,
      ValueChanged<double> onChanged) {
    if (min >= max) return const SizedBox.shrink();
    final clamped = value.clamp(min, max);
    return Row(
      children: [
        SizedBox(width: 80, child: Text(label, style: const TextStyle(fontSize: 12))),
        Expanded(
            child: Slider(value: clamped, min: min, max: max, onChanged: onChanged)),
        SizedBox(
            width: 44,
            child: Text(clamped.toStringAsFixed(1),
                style: const TextStyle(fontSize: 12))),
      ],
    );
  }
}
