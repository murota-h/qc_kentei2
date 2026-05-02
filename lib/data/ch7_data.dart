import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter7 = Chapter(
  number: 7,
  title: '信頼性工学入門',
  subtitle: 'MTBF・故障率・バスタブ曲線・信頼度関数',
  blocks: [
    TextBlock(text: '7.1 信頼性の基本指標', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['指標', '読み方', '意味', '計算式'],
      rows: [
        ['MTBF', 'エムティービーエフ', '平均故障間隔（修理可能型）', '総動作時間 / 故障回数'],
        ['MTTF', 'エムティーティーエフ', '平均故障時間（使い捨て型）', '1 / λ（λ=故障率）'],
        ['MTTR', 'エムティーティーアール', '平均修理時間', '総修理時間 / 修理回数'],
        ['可用率A', 'アベイラビリティ', '使用可能な割合', 'MTBF / (MTBF + MTTR)'],
      ],
    ),
    TextBlock(text: '7.2 バスタブ曲線（故障率の時間変化）', style: TextBlockStyle.h2),
    ChartBlock(chartType: ChartType.bathtubCurve),
    TableBlock(
      headers: ['期間', '略称', '特徴', '対策'],
      rows: [
        ['初期故障期', 'DFR\n(Decreasing Failure Rate)', '設計・製造欠陥で故障率が高く減少傾向', 'エージング・バーンイン試験'],
        ['偶発故障期', 'CFR\n(Constant Failure Rate)', '故障率がほぼ一定、ランダムに発生', '予防保全・定期交換'],
        ['摩耗故障期', 'IFR\n(Increasing Failure Rate)', '疲労・摩耗で故障率が増加', '計画的な更新・廃棄'],
      ],
    ),
    TextBlock(text: '7.3 指数分布モデル（偶発故障期）', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'R(t) = e^(−λt)     （信頼度関数）\nF(t) = 1 − e^(−λt) （不信頼度関数）\nf(t) = λe^(−λt)    （故障密度関数）\nMTTF = 1 / λ',
      explanation: 'λ：故障率（一定）、t：時間\nR(t)：時刻tまで故障しない確率',
    ),
    ChartBlock(chartType: ChartType.reliabilityFunc),
    TextBlock(text: '7.4 直列・並列システムの信頼度', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: '直列システム：Rs = R₁ × R₂ × ... × Rn\n並列システム：Rs = 1 − (1−R₁)(1−R₂)...(1−Rn)',
      explanation: '直列：1つでも壊れると全体が壊れる（最弱リンク）\n並列：全部壊れて初めて全体が壊れる（冗長性）',
    ),
    ExampleBlock(
      number: '例題 7-1',
      question: '信頼度 R=0.9 の部品3個を直列接続したシステムの信頼度を求めよ。'
          'また、同じ部品を並列にした場合も求めよ。',
      answer: '直列：0.729（72.9%）、並列：0.999（99.9%）',
      explanation: '直列：Rs = 0.9 × 0.9 × 0.9 = 0.729\n'
          '並列：Rs = 1 − (1−0.9)³ = 1 − 0.001 = 0.999\n\n'
          '→ 並列化（冗長化）により信頼度が大幅に向上！\n'
          '→ 安全システム・クリティカル部品では並列構成が基本。',
    ),
    ExampleBlock(
      number: '例題 7-2',
      question: '故障率 λ=0.002（回/時）の部品の MTTF と、動作開始から 100時間後の信頼度を求めよ。',
      answer: 'MTTF=500時間、R(100)≈0.819',
      explanation: 'MTTF = 1/λ = 1/0.002 = 500時間\n'
          'R(100) = e^(−0.002×100) = e^(−0.2) ≈ 0.819\n'
          '→ 100時間後、正常に動いている確率は約81.9%',
    ),
  ],
);
