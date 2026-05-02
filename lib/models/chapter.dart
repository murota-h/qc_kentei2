import 'content_block.dart';

class Chapter {
  final int number;
  final String title;
  final String subtitle;
  final List<ContentBlock> blocks;

  const Chapter({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.blocks,
  });
}
