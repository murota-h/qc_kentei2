import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/chapters.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/content_block_widget.dart';

class ChapterScreen extends ConsumerWidget {
  const ChapterScreen({super.key, required this.chapterId});

  final int chapterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chapter = findChapter(chapterId);
    if (chapter == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('エラー')),
        body: const Center(child: Text('章が見つかりませんでした')),
      );
    }

    final notifier = ref.read(progressProvider.notifier);
    final isCompleted = ref.watch(progressProvider
        .select((m) => m[chapterId]?.isCompleted ?? false));
    final isBookmarked = ref.watch(progressProvider
        .select((m) => m[chapterId]?.isBookmarked ?? false));
    final color = AppTheme.chapterColor(chapterId);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: color,
        title: Text(
          '${chapterLabel(chapterId)}　${chapter.title}',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.white,
            ),
            onPressed: () => notifier.toggleBookmark(chapterId),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: chapter.blocks.length + 1, // +1 for completion button
        separatorBuilder: (_, i) =>
            i < chapter.blocks.length - 1 ? const SizedBox(height: 12) : const SizedBox.shrink(),
        itemBuilder: (context, i) {
          if (i < chapter.blocks.length) {
            return ContentBlockWidget(
              block: chapter.blocks[i],
              chapterColor: color,
            );
          }
          // 章末の学習完了ボタン
          return Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 8),
            child: _CompletionButton(
              isCompleted: isCompleted,
              color: color,
              onPressed: () => notifier.setCompleted(chapterId, !isCompleted),
            ),
          );
        },
      ),
    );
  }
}

class _CompletionButton extends StatelessWidget {
  const _CompletionButton({
    required this.isCompleted,
    required this.color,
    required this.onPressed,
  });

  final bool isCompleted;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(isCompleted ? Icons.check_circle : Icons.check_circle_outline),
        label: Text(isCompleted ? 'この章の学習完了済み（タップで取消）' : 'この章を学習済みにする'),
        style: ElevatedButton.styleFrom(
          backgroundColor: isCompleted ? AppTheme.success : color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
