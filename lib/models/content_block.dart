sealed class ContentBlock {
  const ContentBlock();
}

class TextBlock extends ContentBlock {
  final String text;
  final TextBlockStyle style;
  const TextBlock({required this.text, required this.style});
}

class FormulaBlock extends ContentBlock {
  final String formula;
  final String? explanation;
  const FormulaBlock({required this.formula, this.explanation});
}

class TableBlock extends ContentBlock {
  final List<String> headers;
  final List<List<String>> rows;
  const TableBlock({required this.headers, required this.rows});
}

class ExampleBlock extends ContentBlock {
  final String number;
  final String question;
  final String answer;
  final String explanation;
  const ExampleBlock({
    required this.number,
    required this.question,
    required this.answer,
    required this.explanation,
  });
}

class PointBlock extends ContentBlock {
  final String title;
  final String content;
  const PointBlock({required this.title, required this.content});
}

class CautionBlock extends ContentBlock {
  final String content;
  const CautionBlock({required this.content});
}

class ChartBlock extends ContentBlock {
  final ChartType chartType;
  const ChartBlock({required this.chartType});
}

enum TextBlockStyle { h2, h3, body, bullet }

enum ChartType {
  normalDist,
  histogram,
  tDistribution,
  controlChart,
  cpkChart,
  scatterPlot,
  anovaChart,
  bathtubCurve,
  reliabilityFunc,
  ocCurve,
}
