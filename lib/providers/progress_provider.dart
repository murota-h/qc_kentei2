import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/progress.dart';

class ProgressNotifier extends StateNotifier<Map<int, ChapterProgress>> {
  ProgressNotifier() : super({}) {
    _load();
  }

  static const _boxName = 'progress';

  void _load() {
    final box = Hive.box<ChapterProgress>(_boxName);
    state = {for (final p in box.values) p.chapterId: p};
  }

  Future<void> setCompleted(int chapterId, bool value) async {
    final box = Hive.box<ChapterProgress>(_boxName);
    var progress = state[chapterId];
    if (progress == null) {
      progress = ChapterProgress(chapterId: chapterId, isCompleted: value);
      await box.add(progress);
    } else {
      progress.isCompleted = value;
      progress.lastVisited = DateTime.now();
      await progress.save();
    }
    state = {...state, chapterId: progress};
  }

  Future<void> toggleBookmark(int chapterId) async {
    final box = Hive.box<ChapterProgress>(_boxName);
    var progress = state[chapterId];
    if (progress == null) {
      progress = ChapterProgress(chapterId: chapterId, isBookmarked: true);
      await box.add(progress);
    } else {
      progress.isBookmarked = !progress.isBookmarked;
      await progress.save();
    }
    state = {...state, chapterId: progress};
  }

  bool isCompleted(int chapterId) => state[chapterId]?.isCompleted ?? false;
  bool isBookmarked(int chapterId) => state[chapterId]?.isBookmarked ?? false;
}

final progressProvider =
    StateNotifierProvider<ProgressNotifier, Map<int, ChapterProgress>>(
  (ref) => ProgressNotifier(),
);
