import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter2a = Chapter(
  number: 2,
  title: 'データの統計的解析',
  subtitle: '正規分布・基本統計量・標準化',
  blocks: [
    TextBlock(text: '2.1 基本統計量', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['統計量', '記号', '意味', '計算式'],
      rows: [
        ['平均', 'x̄', 'データの重心', 'Σxᵢ / n'],
        ['分散', 's²', 'ばらつきの二乗平均', 'Σ(xᵢ−x̄)² / (n−1)'],
        ['標準偏差', 's', 'ばらつきの大きさ', '√s²'],
        ['変動係数', 'CV', '相対的ばらつき', 's / x̄ × 100(%)'],
        ['歪度', 'γ₁', '分布の非対称性', '3次モーメント'],
        ['尖度', 'γ₂', '分布の鋭さ', '4次モーメント（正規分布=0）'],
      ],
    ),
    ChartBlock(chartType: ChartType.histogram),
    TextBlock(text: '2.2 正規分布', style: TextBlockStyle.h2),
    TextBlock(
      text: '自然的・製造のばらつきの多くは正規分布に従います。平均μと標準偏差σで完全に決まります。',
      style: TextBlockStyle.body,
    ),
    ChartBlock(chartType: ChartType.normalDist),
    PointBlock(
      title: '3σルール（必ず覚える）',
      content: 'μ±1σ の範囲に全データの 68.27%\n'
          'μ±2σ の範囲に全データの 95.45%\n'
          'μ±3σ の範囲に全データの 99.73%',
    ),
    TextBlock(text: '2.3 標準化（z変換）', style: TextBlockStyle.h2),
    TextBlock(
      text: '異なる単位・スケールのデータを比較するために、データを標準正規分布（μ=0, σ=1）に変換します。',
      style: TextBlockStyle.body,
    ),
    FormulaBlock(
      formula: 'z = (x − μ) / σ',
      explanation: 'z：標準化得点（標準スコア）、x：測定値、μ：平均、σ：標準偏差',
    ),
    ExampleBlock(
      number: '例題 2-1',
      question: 'ある製品の長さの平均が 50.0mm、標準偏差が 2.0mm のとき、'
          '測定値 54.0mm の z 値を求め、その値以上になる確率を求めよ（標準正規分布表使用）。',
      answer: 'z = 2.0、確率 ≈ 2.28%',
      explanation: 'z = (54.0 − 50.0) / 2.0 = 2.0\n'
          '標準正規分布表から P(Z ≤ 2.0) ≈ 0.9772\n'
          'この値より大きいのは全体の約 2.28%',
    ),
    TextBlock(text: '2.4 ヒストグラムの読み方', style: TextBlockStyle.h2),
    TableBlock(
      headers: ['形状', '工程の状態', '対応'],
      rows: [
        ['左右対称の釣鐘型', '正常な安定工程', '定期的に監視を継続'],
        ['右に裾が長い（右歪）', '高い方に少数値が多い', '上限規格の確認'],
        ['二峰型', '2つの異なる集団が混在', '層別して分析'],
        ['歯抜け型', '規格外れを除く選別実施の疑い', '全数検査の見直し'],
        ['歯くし型', '測定の丸め誤差・記録ミス', '測定方法の見直し'],
      ],
    ),
    ExampleBlock(
      number: '例題 2-2',
      question: 'ヒストグラムが「二峰型（サドル型）」を示している場合、最も考えられる原因はどれか。\n'
          '① 測定誤差が大きい、② 異なる条件の工程が混在、③ 規格外れを除去している、④ 工程が安定している',
      answer: '② 異なる条件の工程が混在',
      explanation: '二峰型は2つのグループが混在しているサイン。'
          '例えば昼夜の違い、機械Aと機械Bの違いなど。層別して分析することで原因を特定できる。',
    ),
  ],
);
