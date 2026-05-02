import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/chapters.dart';
import '../models/chapter.dart';
import '../providers/bookmark_provider.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completedCount = ref.watch(completedCountProvider);
    final notifier = ref.read(progressProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('QC検定2級 学習ガイド',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _ProgressCard(
                  completed: completedCount, total: allChapters.length),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final chapter = allChapters[i];
                  final isCompleted =
                      notifier.isCompleted(chapter.number);
                  return _ChapterCard(
                    chapter: chapter,
                    isCompleted: isCompleted,
                    onTap: () => context.push('/chapter/${chapter.number}'),
                  );
                },
                childCount: allChapters.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.1,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'ホーム'),
          NavigationDestination(icon: Icon(Icons.bookmark), label: 'ブックマーク'),
        ],
        selectedIndex: 0,
        onDestinationSelected: (i) {
          if (i == 1) context.push('/bookmarks');
        },
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.completed, required this.total});

  final int completed;
  final int total;

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? completed / total : 0.0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('学習進捗',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text('$completed / $total セクション',
                    style: const TextStyle(
                        color: AppTheme.primary, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.grey[200],
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppTheme.primary),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              completed == total && total > 0
                  ? '全セクション学習完了！'
                  : '残り ${total - completed} セクション',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChapterCard extends StatelessWidget {
  const _ChapterCard({
    required this.chapter,
    required this.isCompleted,
    required this.onTap,
  });

  final Chapter chapter;
  final bool isCompleted;
  final VoidCallback onTap;

  String get _label => chapterLabel(chapter.number);
  Color get _color => AppTheme.chapterColor(chapter.number);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 6,
              color: _color,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _label,
                          style: TextStyle(
                              fontSize: 11,
                              color: _color,
                              fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        if (isCompleted)
                          const Icon(Icons.check_circle,
                              size: 16, color: AppTheme.success),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chapter.title,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chapter.subtitle,
                      style:
                          TextStyle(fontSize: 11, color: Colors.grey[600]),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
