import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'progress_provider.dart';

// ブックマーク済みチャプターIDリストを progressProvider から導出
final bookmarkProvider = Provider<List<int>>((ref) {
  final progress = ref.watch(progressProvider);
  return progress.entries
      .where((e) => e.value.isBookmarked)
      .map((e) => e.key)
      .toList()
    ..sort();
});

// 完了済みチャプター数
final completedCountProvider = Provider<int>((ref) {
  final progress = ref.watch(progressProvider);
  return progress.values.where((p) => p.isCompleted).length;
});
