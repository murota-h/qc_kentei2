import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter8 = Chapter(
  number: 8,
  title: '抜取検査',
  subtitle: 'OC曲線・生産者リスク・消費者リスク・AQL',
  blocks: [
    TextBlock(text: '8.1 抜取検査の種類', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['方式', '内容', '適用場面'],
      rows: [
        ['規準型', '生産者・消費者双方のリスクを考慮', '新しい取引先・品質不明'],
        ['選別型', '不合格ロットを全数検査して不良品除去', '検査コストが安い場合'],
        ['調整型', '品質実績によって検査水準を調整', 'JIS Z 9015（継続的な取引）'],
        ['連続生産型', 'ライン上の連続した製品に適用', 'フロー生産ライン'],
      ],
    ),
    TextBlock(text: '8.2 OC曲線（検査特性曲線）', style: TextBlockStyle.h2),
    TextBlock(
      text: '不良率 p と合格確率 L(p) の関係を示す曲線です。'
          '抜取検査の識別能力を評価するために使います。',
      style: TextBlockStyle.body,
    ),
    ChartBlock(chartType: ChartType.ocCurve),
    PointBlock(
      title: 'OC曲線を読むポイント',
      content: 'nが大きいほど → 曲線が急峻になる（識別力が上がる）\n'
          'cが小さいほど → 合格確率全体が下がる（厳しい検査）\n'
          '理想のOC曲線：AQL以下で合格率100%、LTPD以上で合格率0%（理想的だが実現不可能）',
    ),
    TextBlock(text: '8.3 生産者リスク・消費者リスク', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'α（生産者リスク）= P(ロットが不合格 | p=AQL)\nβ（消費者リスク）= P(ロットが合格  | p=LTPD)',
      explanation: 'α：良いロットが不合格になる確率（通常5%以下）\nβ：不良ロットが合格になってしまう確率（通常10%以下）',
    ),
    TableBlock(
      headers: ['用語', '定義', '立場'],
      rows: [
        ['AQL（合格品質水準）', '合格させたい最大不良率', '生産者保護'],
        ['LQL/LTPD（限界品質水準）', '不合格にしたい最小不良率', '消費者保護'],
        ['AOQL（平均出検品質限界）', '選別後の平均不良率の最大値', '選別型検査で使用'],
      ],
    ),
    ExampleBlock(
      number: '例題 8-1',
      question: 'n=50、c=1 の抜取検査において、不良率 p=2% のロットが合格する確率を'
          'ポアソン近似で求めよ。',
      answer: 'L(p) ≈ 73.6%',
      explanation: 'np = 50 × 0.02 = 1.0\n'
          'ポアソン分布 P(X≤1 | λ=1.0)\n'
          'P(X=0) = e^(−1) = 0.3679\n'
          'P(X=1) = e^(−1) × 1 = 0.3679\n'
          'L(p) = P(X=0) + P(X=1) = 0.3679 + 0.3679 = 0.7358 ≈ 73.6%',
    ),
    ExampleBlock(
      number: '例題 8-2',
      question: '抜取検査でサンプル数を増やすと OC曲線はどのように変化するか。最も適切なものを選べ。\n'
          '① 曲線が右に移動する\n'
          '② 曲線がより急峻になる\n'
          '③ 曲線が左に移動する\n'
          '④ 曲線の形は変わらない',
      answer: '② 曲線がより急峻になる',
      explanation: 'サンプル数 n を増やすと識別力が上がる。\n'
          '良いロット（pが低い）はほぼ確実に合格し、\n'
          '悪いロット（pが高い）はほぼ確実に不合格になる。\n'
          '→ OC曲線がより急峻な形（理想に近い形）になる。',
    ),
  ],
);
