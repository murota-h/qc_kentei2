import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/chapters.dart';
import '../providers/bookmark_provider.dart';
import '../theme/app_theme.dart';

class BookmarkScreen extends ConsumerWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarkedIds = ref.watch(bookmarkProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('ブックマーク')),
      body: bookmarkedIds.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bookmark_border, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text('ブックマークした章がありません',
                      style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 4),
                  Text('章画面の右上のアイコンから追加できます',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: bookmarkedIds.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final id = bookmarkedIds[i];
                final chapter = findChapter(id);
                if (chapter == null) return const SizedBox.shrink();
                final color = AppTheme.chapterColor(id);

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: Container(
                      width: 4,
                      height: double.infinity,
                      color: color,
                    ),
                    title: Text(
                      '${chapterLabel(id)}　${chapter.title}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    subtitle: Text(
                      chapter.subtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Icon(Icons.chevron_right, color: color),
                    onTap: () => context.push('/chapter/$id'),
                  ),
                );
              },
            ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'ホーム'),
          NavigationDestination(icon: Icon(Icons.bookmark), label: 'ブックマーク'),
        ],
        selectedIndex: 1,
        onDestinationSelected: (i) {
          if (i == 0) context.pop();
        },
      ),
    );
  }
}
