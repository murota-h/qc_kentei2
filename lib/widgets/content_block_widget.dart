import 'package:flutter/material.dart';
import '../models/content_block.dart';
import 'text_block_widget.dart';
import 'formula_block_widget.dart';
import 'table_block_widget.dart';
import 'example_block_widget.dart';
import 'point_block_widget.dart';
import 'charts/normal_dist_chart.dart';
import 'charts/histogram_chart.dart';
import 'charts/control_chart_widget.dart';
import 'charts/cpk_chart_widget.dart';
import 'charts/scatter_chart_widget.dart';
import 'charts/t_dist_chart.dart';
import 'charts/bathtub_curve_painter.dart';
import 'charts/reliability_chart.dart';
import 'charts/oc_curve_chart.dart';
import 'charts/anova_chart_widget.dart';

class ContentBlockWidget extends StatelessWidget {
  const ContentBlockWidget({
    super.key,
    required this.block,
    required this.chapterColor,
  });

  final ContentBlock block;
  final Color chapterColor;

  @override
  Widget build(BuildContext context) {
    return switch (block) {
      TextBlock b => TextBlockWidget(block: b),
      FormulaBlock b => FormulaBlockWidget(block: b),
      TableBlock b => TableBlockWidget(block: b),
      ExampleBlock b =>
        ExampleBlockWidget(block: b, chapterColor: chapterColor),
      PointBlock b => PointBlockWidget(block: b),
      CautionBlock b => CautionBlockWidget(block: b),
      ChartBlock b => _buildChart(b.chartType),
    };
  }

  Widget _buildChart(ChartType type) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: switch (type) {
        ChartType.normalDist => const NormalDistChart(),
        ChartType.histogram => const HistogramChart(),
        ChartType.tDistribution => const TDistChart(),
        ChartType.controlChart => const ControlChartWidget(),
        ChartType.cpkChart => const CpkChartWidget(),
        ChartType.scatterPlot => const ScatterChartWidget(),
        ChartType.anovaChart => const AnovaChartWidget(),
        ChartType.bathtubCurve => const BathtubCurveWidget(),
        ChartType.reliabilityFunc => const ReliabilityChart(),
        ChartType.ocCurve => const OcCurveChart(),
      },
    );
  }
}
