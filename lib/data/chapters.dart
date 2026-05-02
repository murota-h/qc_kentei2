import '../models/chapter.dart';
import 'ch1_data.dart';
import 'ch2a_data.dart';
import 'ch2b_data.dart';
import 'ch3_data.dart';
import 'ch4_data.dart';
import 'ch5_data.dart';
import 'ch6_data.dart';
import 'ch7_data.dart';
import 'ch8_data.dart';

const allChapters = [
  chapter1,
  chapter2a,
  chapter2b,
  chapter3,
  chapter4,
  chapter5,
  chapter6,
  chapter7,
  chapter8,
];

Chapter? findChapter(int id) {
  try {
    return allChapters.firstWhere((c) => c.number == id);
  } catch (_) {
    return null;
  }
}

String chapterLabel(int number) {
  return switch (number) {
    21 => '第2章（後半）',
    _ => '第$number章',
  };
}
