import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter6 = Chapter(
  number: 6,
  title: '実験計画法',
  subtitle: '一元配置・二元配置・直交表・分散分析表',
  blocks: [
    TextBlock(text: '6.1 実験計画法の基本概念', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['用語', '意味', '例'],
      rows: [
        ['因子（Factor）', '特性値に影響を与える変数', '温度・圧力・素材'],
        ['水準（Level）', '因子がとる値', '温度：80℃/100℃/120℃'],
        ['繰り返し（Replication）', '同じ条件での反復実験', '各条件で3回実施'],
        ['ブロック（Block）', '誤差を制御する単位', '日付・作業者・機械'],
        ['交互作用', '因子の組み合わせによる特別な効果', '温度×時間の相乗効果'],
      ],
    ),
    TextBlock(text: '6.2 一元配置分散分析', style: TextBlockStyle.h2),
    TextBlock(
      text: '1つの因子（複数水準）が特性値に有意な影響を与えるか検定します。',
      style: TextBlockStyle.body,
    ),
    FormulaBlock(
      formula: '変動の分解：ST = SA + Se\n\n'
          'F₀ = VA / Ve = (SA/φA) / (Se/φe)\n\n'
          'φA = a − 1  （aは水準数）\n'
          'φe = N − a  （Nは全データ数）',
      explanation: 'F₀ > F(φA, φe, α) のとき因子Aは有意\nF表はF分布表から読む',
    ),
    ChartBlock(chartType: ChartType.anovaChart),
    TextBlock(text: '6.3 分散分析表（ANOVAテーブル）', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['要因', '変動 S', '自由度 φ', '分散 V', 'F値', '判定'],
      rows: [
        ['因子A', 'SA', 'a−1', 'SA/φA', 'VA/Ve', 'F表と比較'],
        ['誤差e', 'Se', 'N−a', 'Se/φe', '−', '−'],
        ['計(T)', 'ST', 'N−1', '−', '−', '−'],
      ],
    ),
    ExampleBlock(
      number: '例題 6-1',
      question: '3水準（A1, A2, A3）各3回の実験、測定値：\n'
          'A1: [10, 12, 11]、A2: [15, 14, 16]、A3: [8, 9, 10]\n'
          '一元配置分散分析を行い、有意水準5%で因子Aの効果を検定せよ。',
      answer: '因子Aは有意（有意差あり）',
      explanation: '総平均 T̄ = (33+45+27)/9 = 105/9 = 11.67\n'
          '各水準平均：A1=11.0, A2=15.0, A3=9.0\n\n'
          'SA = 3×[(11.0−11.67)²+(15.0−11.67)²+(9.0−11.67)²]\n'
          '   = 3×[0.449+11.089+7.129] = 3×18.667 = 56.0\n'
          'φA = 3−1 = 2、VA = 56.0/2 = 28.0\n\n'
          'Se（誤差）: 各データ−各水準平均の二乗和 = 2.0\n'
          'φe = 9−3 = 6、Ve = 2.0/6 = 0.333\n\n'
          'F₀ = 28.0/0.333 = 84.1\n'
          'F(2, 6, 0.05) = 5.14\n'
          '84.1 >> 5.14 → 因子Aは有意',
    ),
    TextBlock(text: '6.4 直交表 L₉（3⁴）', style: TextBlockStyle.h2),
    TextBlock(
      text: '9回の実験で4因子（各3水準）の主効果を推定できます。'
          '完全実験（3⁴=81回）の1/9の実験数で済みます。',
      style: TextBlockStyle.body,
    ),
    TableBlock(
      headers: ['実験No.', '因子A', '因子B', '因子C', '因子D', '特性値 y'],
      rows: [
        ['1', '1', '1', '1', '1', '−'],
        ['2', '1', '2', '2', '2', '−'],
        ['3', '1', '3', '3', '3', '−'],
        ['4', '2', '1', '2', '3', '−'],
        ['5', '2', '2', '3', '1', '−'],
        ['6', '2', '3', '1', '2', '−'],
        ['7', '3', '1', '3', '2', '−'],
        ['8', '3', '2', '1', '3', '−'],
        ['9', '3', '3', '2', '1', '−'],
      ],
    ),
    PointBlock(
      title: '直交表のポイント',
      content: 'L₄（2³）：2水準4因子以下\n'
          'L₈（2⁷）：2水準7因子以下（実務でよく使う）\n'
          'L₉（3⁴）：3水準4因子以下\n'
          'L₁₈（2¹×3⁷）：2水準1因子・3水準7因子（混合型）\n\n'
          '→  交互作用が重要な実験では直交表の使い方に注意が必要',
    ),
  ],
);
