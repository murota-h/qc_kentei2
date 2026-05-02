import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter2b = Chapter(
  number: 21,
  title: '推定・検定',
  subtitle: '区間推定・t検定・χ²検定・第1種・第2種の誤り',
  blocks: [
    TextBlock(text: '2.5 点推定と区間推定', style: TextBlockStyle.h2),
    TextBlock(
      text: '母集団の真の値（母数）をサンプルデータから推定する手法です。'
          '点推定は1つの値、区間推定は信頼区間を求めます。',
      style: TextBlockStyle.body,
    ),
    FormulaBlock(
      formula: 'x̄ − t(φ, α) × (s/√n)  ≤  μ  ≤  x̄ + t(φ, α) × (s/√n)',
      explanation: 'x̄：標本平均、s：標本標準偏差、n：サンプル数\n'
          't(φ, α)：自由度φ、有意水準αのt値\n'
          'φ = n − 1（自由度）',
    ),
    TextBlock(text: '2.6 仮説検定の手順', style: TextBlockStyle.h2),
    TextBlock(
      text: '① 帰無仮説 H₀ と対立仮説 H₁ を設定する\n'
          '② 有意水準 α を設定する（通常 5% または 1%）\n'
          '③ 検定統計量を計算する\n'
          '④ 棄却域と検定統計量を比較する\n'
          '⑤ 判定（棄却域に入れば H₀ を棄却、有意差あり）',
      style: TextBlockStyle.body,
    ),
    PointBlock(
      title: '2種類の誤り（重要・頻出）',
      content: '第1種の誤り（α）：本当は正しい H₀ を棄却してしまうエラー\n'
          '  → 有意水準α = 誤って棄却する確率の上限\n\n'
          '第2種の誤り（β）：本当は誤りの H₀ を採択してしまうエラー\n'
          '  → 検出力 = 1 − β（真の差を検出できる確率）\n\n'
          '→  αを小さくすると β は大きくなる（トレードオフ）',
    ),
    TextBlock(text: '2.7 一標本 t 検定（母平均の検定）', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 't₀ = (x̄ − μ₀) / (s / √n)',
      explanation: 'μ₀：検定する母平均の値\n'
          '自由度 φ = n − 1\n'
          '|t₀| > t(φ, α) のとき H₀ を棄却',
    ),
    ChartBlock(chartType: ChartType.tDistribution),
    ExampleBlock(
      number: '例題 2-3',
      question: 'ある部品の長さの規格値は 100.0mm。10個を抽出すると、'
          '平均 101.2mm、標準偏差 1.8mm だった。有意水準5%で規格値からずれているか検定せよ。',
      answer: '有意差なし（規格値からのずれとは言えない）',
      explanation: 't₀ = (101.2 − 100.0) / (1.8/√10) = 1.2 / 0.569 = 2.109\n'
          '自由度 φ = 10−1 = 9\n'
          'ｔ表から t(9, 0.05) = 2.262（両側）\n'
          '|t₀| = 2.109 < 2.262 → 棄却域に入らない\n'
          '→ 有意水準5%で有意差なし',
    ),
    TextBlock(text: '2.8 二標本 t 検定（2つの母平均の比較）', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 't₀ = (x̄₁ − x̄₂) / √(Vp × (1/n₁ + 1/n₂))\nVp = (S₁ + S₂) / (n₁ + n₂ − 2)',
      explanation: 'Vp：プールした分散、S₁, S₂：各群の偏差平方和\n自由度 φ = n₁ + n₂ − 2',
    ),
    TextBlock(text: '2.9 χ²検定（適合度・独立性）', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'χ²₀ = Σ (Oᵢ − Eᵢ)² / Eᵢ',
      explanation: 'Oᵢ：観測度数、Eᵢ：期待度数\n'
          '自由度：適合度=(カテゴリ数−1)、独立性=(行数−1)(列数−1)',
    ),
    ExampleBlock(
      number: '例題 2-4',
      question: 'さいころを60回振り、各目が出た回数が [8, 12, 9, 11, 10, 10] だった。'
          'このさいころは公平か？（有意水準5%）',
      answer: '有意差なし（公平なさいころと言える）',
      explanation: '期待値：各目 60/6 = 10回\n'
          'χ²₀ = (8−10)²/10 + (12−10)²/10 + (9−10)²/10 + (11−10)²/10 + 0 + 0\n'
          '= 0.4+0.4+0.1+0.1+0+0 = 1.0\n'
          '自由度 φ = 6−1 = 5\n'
          'χ²(5, 0.05) = 11.07\n'
          '1.0 < 11.07 → 棄却せず',
    ),
  ],
);
