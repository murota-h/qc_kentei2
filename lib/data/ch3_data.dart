import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter3 = Chapter(
  number: 3,
  title: '管理図',
  subtitle: 'X̄-R管理図・管理限界・判定ルール',
  blocks: [
    TextBlock(text: '3.1 管理図の基本概念', style: TextBlockStyle.h2),
    TextBlock(
      text: '工程を安定状態に保つために時系列で監視するための図です。'
          '管理限界線（UCL・LCL）は、偶然のばらつきの範囲を統計的に示します。'
          '管理限界線を外れた点は「異常原因」によるものとして対処します。',
      style: TextBlockStyle.body,
    ),
    TextBlock(text: '3.2 X̄-R管理図の管理限界計算', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'UCLx = X̄̄ + A₂ × R̄\nCLx  = X̄̄\nLCLx = X̄̄ − A₂ × R̄\n\n'
          'UCLR = D₄ × R̄\nCLR  = R̄\nLCLR = D₃ × R̄',
      explanation: 'A₂, D₃, D₄：サブグループサイズnに依存する係数（管理図係数表より）\n'
          'n=2: A₂=1.880, D₃=なし, D₄=3.267\n'
          'n=3: A₂=1.023, D₃=なし, D₄=2.575\n'
          'n=4: A₂=0.729, D₃=なし, D₄=2.282\n'
          'n=5: A₂=0.577, D₃=なし, D₄=2.114\n'
          'n=6: A₂=0.483, D₃=なし, D₄=2.004\n'
          'n≥7からD₃に値が入る',
    ),
    ChartBlock(chartType: ChartType.controlChart),
    TableBlock(
      headers: ['管理図', 'データ種別', '用途'],
      rows: [
        ['X̄-R図', '計量値', '平均値とばらつきを同時管理'],
        ['X-Rs図', '計量値（n=1）', '1個ずつ測定する工程'],
        ['np図', '計数値（不適合品数）', 'サンプルサイズ一定の不良品数'],
        ['p図', '計数値（不適合品率）', 'サンプルサイズが変わる場合'],
        ['c図', '計数値（欠点数）', '1製品あたりの傷・欠点数'],
        ['u図', '計数値（単位あたり欠点数）', '製品サイズが異なる場合'],
      ],
    ),
    PointBlock(
      title: '管理状態の判定ルール（主要4ルール）',
      content: 'ルール1：1点が管理限界線の外にある\n'
          'ルール2：連続9点が中心線の同じ側にある\n'
          'ルール3：連続6点が上昇または下降している（傾向）\n'
          'ルール4：連続14点が交互に上下している',
    ),
    ExampleBlock(
      number: '例題 3-1',
      question: 'サブグループサイズn=5、20組のデータから X̄̄=25.4、R̄=3.2 を得た。'
          'X̄管理図の UCL と LCL を求めよ。\n係数：A₂=0.577',
      answer: 'UCL=27.25、LCL=23.55',
      explanation: 'UCLx = 25.4 + 0.577 × 3.2 = 25.4 + 1.846 = 27.25\n'
          'LCLx = 25.4 − 0.577 × 3.2 = 25.4 − 1.846 = 23.55\n\n'
          'R管理図：UCLR = 2.114 × 3.2 = 6.76（n=5でD₃はなし）',
    ),
    ExampleBlock(
      number: '例題 3-2',
      question: 'np管理図において n=100、過去20組の不適合品数の合計が 60 のとき、UCL を求めよ。',
      answer: 'UCL ≈ 8.12',
      explanation: 'p̄ = 60 / (100×20) = 0.030\n'
          'np̄ = 100 × 0.030 = 3.0\n'
          'σ = √(np̄(1−p̄)) = √(3.0×0.97) = √2.91 = 1.706\n'
          'UCL = np̄ + 3σ = 3.0 + 3×1.706 = 3.0 + 5.12 = 8.12\n'
          '※ 教科書によって若干値が異なる場合があります',
    ),
  ],
);
