import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter4 = Chapter(
  number: 4,
  title: '工程能力指数',
  subtitle: 'Cp・Cpk・工程解析・改善方針',
  blocks: [
    TextBlock(text: '4.1 工程能力指数とは', style: TextBlockStyle.h2),
    TextBlock(
      text: '工程が規格を満たせる能力を数値化した指標です。'
          'Cp は偏りを無視した能力、Cpk は偏りを考慮した実効値を表します。',
      style: TextBlockStyle.body,
    ),
    FormulaBlock(
      formula: 'Cp  = (SU − SL) / (6σ)\nCpk = min[(SU − x̄)/3σ,  (x̄ − SL)/3σ]',
      explanation: 'SU：規格上限、SL：規格下限\n'
          'x̄：工程平均、σ：工程標準偏差\n'
          'Cp = Cpk のとき → 工程平均が規格中心と一致',
    ),
    ChartBlock(chartType: ChartType.cpkChart),
    TableBlock(
      headers: ['Cpk値', '判定', '不良率の目安', '対応'],
      rows: [
        ['1.67以上', '非常に優秀', '0.6ppm以下', '検査を簡略化できる水準'],
        ['1.33〜1.67', '十分（目標水準）', '64ppm以下', '現状維持・抜き取り検査'],
        ['1.00〜1.33', 'やや不足', '2700ppm以下', '工程改善が必要'],
        ['0.67〜1.00', '不足（不良発生中）', '〜45000ppm', '緊急対応・全数検査'],
        ['0.67未満', '深刻', '大量不良', '設計・工程の根本見直し'],
      ],
    ),
    PointBlock(
      title: 'Cp と Cpk の違いを理解する',
      content: 'Cp=1.5, Cpk=0.7 → 工程能力はあるが平均が規格外にずれている\n'
          '対策：平均を規格中心に調整する（σの改善は不要）\n\n'
          'Cp=0.8, Cpk=0.8 → Cp=Cpk → 平均は中心だがばらつきが大きい\n'
          '対策：σを小さくする（ばらつき低減）',
    ),
    ExampleBlock(
      number: '例題 4-1',
      question: '規格 SU=12.0mm、SL=8.0mm、工程平均 x̄=10.8mm、σ=0.6mm のとき Cp と Cpk を求めよ。',
      answer: 'Cp=1.11、Cpk=0.67',
      explanation: 'Cp = (12.0−8.0)/(6×0.6) = 4.0/3.6 = 1.11\n'
          'Cpk = min[(12.0−10.8)/(3×0.6), (10.8−8.0)/(3×0.6)]\n'
          '    = min[1.2/1.8, 2.8/1.8] = min[0.67, 1.56] = 0.67\n\n'
          '→ 平均が規格中心(10.0mm)からずれているため Cpk が低い。\n'
          '→ 平均を中心に調整すれば Cpk は改善できる。',
    ),
    ExampleBlock(
      number: '例題 4-2',
      question: 'Cp = 1.50、Cpk = 0.90 のとき、工程の状況として正しいものはどれか。\n'
          '① 工程平均が規格中心からずれている\n'
          '② ばらつきが大きすぎる\n'
          '③ 工程能力が十分で問題ない\n'
          '④ 規格が厳しすぎる',
      answer: '① 工程平均が規格中心からずれている',
      explanation: 'Cp > Cpk の差が大きいほど平均のずれが大きい。\n'
          'Cp=1.50 は「工程能力自体は十分」を意味する。\n'
          'Cpk=0.90 は「実際には不良が出ている」ことを示す。\n'
          '→ 平均を規格中心に修正すれば Cpk は 1.50 に改善できる。',
    ),
  ],
);
