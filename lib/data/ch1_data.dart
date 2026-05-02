import '../models/chapter.dart';
import '../models/content_block.dart';

const chapter1 = Chapter(
  number: 1,
  title: '品質管理の基本',
  subtitle: 'TQM・QCストーリー・新QC七つ道具',
  blocks: [
    TextBlock(text: '1.1 TQM（総合的品質管理）', style: TextBlockStyle.h2),
    TextBlock(
      text: 'TQM（Total Quality Management）とは、全社員が参加して品質を継続的に改善する経営管理手法です。'
          '2級では、なぜTQMが必要か、組織論・経営論の視点から理解することが求められます。',
      style: TextBlockStyle.body,
    ),
    TableBlock(
      headers: ['柱', '内容', '現場での実践例'],
      rows: [
        ['顧客志向', '顧客ニーズを最優先に設計・製造', '不良品流出ゼロ活動'],
        ['全員参加', 'QCサークルなどで全員が改善に参加', '小集団QC活動'],
        ['PDCA', '計画→実施→確認→処置のサイクル', '月次改善レビュー'],
        ['プロセス管理', '結果でなくプロセスを管理する', '工程管理・巡回点検'],
      ],
    ),
    TextBlock(text: '1.2 QCストーリー（問題解決の8ステップ）', style: TextBlockStyle.h2),
    TextBlock(
      text: '問題解決型QCストーリーは以下の8ステップで構成されます：\n'
          '① テーマ選定 → ② 現状把握 → ③ 目標設定 → ④ 要因解析\n'
          '→ ⑤ 対策立案 → ⑥ 対策実施 → ⑦ 効果確認 → ⑧ 標準化',
      style: TextBlockStyle.body,
    ),
    PointBlock(
      title: '課題達成型 vs 問題解決型',
      content: '問題解決型：悪い現状を改善する（不良低減など）\n'
          '課題達成型：良い目標に向かって新しい取り組みをする（新製品開発など）\n'
          '→ 2級ではこの違いを問う問題が頻出',
    ),
    TextBlock(text: '1.3 新QC七つ道具（N7）', style: TextBlockStyle.h2),
    TextBlock(
      text: '言語データを整理・分析するための7つの手法です。定量データを扱う「QC七つ道具」と対をなします。',
      style: TextBlockStyle.body,
    ),
    TableBlock(
      headers: ['道具', '用途', '特徴'],
      rows: [
        ['親和図法', '混沌とした問題を整理', '付箋でKJ法的にグルーピング'],
        ['連関図法', '原因と結果の複雑な関係を把握', '矢印で因果関係を可視化'],
        ['系統図法', '目的達成の手段を展開', 'ツリー構造で手段を細分化'],
        ['マトリックス図法', '2要素の関係を整理', '行列で対応関係を明確化'],
        ['アロー・ダイアグラム', '日程計画・進捗管理', 'PERT図・クリティカルパスを把握'],
        ['PDPC法', '予測される障害に対して事前対策', '工程決定プログラム図'],
        ['マトリックス・データ解析', '多変量データの見える化', '主成分分析に相当'],
      ],
    ),
    ExampleBlock(
      number: '例題 1-1',
      question: '問題解決型QCストーリーにおいて、「現状把握」の次に行うべきステップはどれか。\n'
          '① 対策立案、② 目標設定、③ 要因解析、④ 効果確認',
      answer: '② 目標設定',
      explanation: '現状把握 → 目標設定 → 要因解析 → 対策立案 の順。目標を決めてから要因を探すことが重要。',
    ),
    ExampleBlock(
      number: '例題 1-2',
      question: '新QC七つ道具のうち、「複雑に絡み合った問題の原因と結果の関係を矢印で結んで明らかにする」手法はどれか。',
      answer: '連関図法',
      explanation: '特性要因図（魚の骨）との違いに注意。連関図法は原因が循環したり、複数の結果に絡る場合に使える。'
          '特性要因図は一方向の因果関係のみ。',
    ),
  ],
);
