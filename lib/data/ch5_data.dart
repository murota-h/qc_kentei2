import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter5 = Chapter(
  number: 5,
  title: '相関・回帰分析',
  subtitle: '相関係数・回帰直線・残差分析',
  blocks: [
    TextBlock(text: '5.1 相関係数 r', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'r = Sxy / √(Sxx × Syy)\n\n'
          'Sxx = Σ(xᵢ−x̄)²\n'
          'Syy = Σ(yᵢ−ȳ)²\n'
          'Sxy = Σ(xᵢ−x̄)(yᵢ−ȳ)',
      explanation: '−1 ≤ r ≤ 1\nr > 0：正の相関、r < 0：負の相関、r = 0：無相関',
    ),
    ChartBlock(chartType: ChartType.scatterPlot),
    TableBlock(
      headers: ['|r|の値', '相関の強さ', '回帰モデルの適用'],
      rows: [
        ['0.9以上', '非常に強い相関', '回帰モデルが高精度で有効'],
        ['0.7〜0.9', '強い相関あり', '回帰モデルが有効'],
        ['0.4〜0.7', '中程度の相関', '参考程度に利用'],
        ['0.2〜0.4', '弱い相関', '他の変数を検討'],
        ['0.2未満', 'ほぼ無相関', '直線関係はない'],
      ],
    ),
    CautionBlock(
      content: '「擬似相関」に注意！相関係数が高くても因果関係とは限りません。'
          '第3の変数（交絡変数）が両者に影響している可能性が常にあります。\n'
          '例：アイスの売上と熱中症患者数の相関 → 共通原因は「気温」',
    ),
    TextBlock(text: '5.2 単回帰分析', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'ŷ = b₀ + b₁x\n\nb₁ = Sxy / Sxx  （回帰係数）\nb₀ = ȳ − b₁x̄   （切片）',
      explanation: 'b₁：xが1増えるときのyの変化量\nb₀：x=0のときのyの予測値',
    ),
    ExampleBlock(
      number: '例題 5-1',
      question: 'x̄=5, ȳ=12, Sxx=40, Sxy=80 のとき回帰直線の式を求めよ。',
      answer: 'ŷ = 2.0 + 2.0x',
      explanation: 'b₁ = Sxy / Sxx = 80 / 40 = 2.0\n'
          'b₀ = ȳ − b₁x̄ = 12 − 2.0 × 5 = 2.0\n'
          '→ 回帰直線：ŷ = 2.0 + 2.0x\n'
          '確認：x=5のとき ŷ = 2.0+10.0 = 12.0 = ȳ（回帰直線は(x̄, ȳ)を通る）',
    ),
    TextBlock(text: '5.3 決定係数 R²', style: TextBlockStyle.h2),
    FormulaBlock(
      formula: 'R² = r²   （単回帰の場合）\nR² = 1 − Se/Syy',
      explanation: 'R²：回帰式がデータのばらつきを何%説明できるか\nR²=0.81 → 81%が回帰式で説明できる',
    ),
    ExampleBlock(
      number: '例題 5-2',
      question: '相関係数 r=0.8 のとき、回帰式によって説明できるばらつきの割合（決定係数）を求めよ。',
      answer: 'R² = 0.64（64%）',
      explanation: 'R² = r² = 0.8² = 0.64\n'
          '→ yのばらつきの64%がxとの回帰直線で説明できる\n'
          '→ 残り36%は他の要因や誤差によるもの',
    ),
  ],
);
