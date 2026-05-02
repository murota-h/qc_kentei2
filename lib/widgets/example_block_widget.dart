import 'package:flutter/material.dart';
import '../models/content_block.dart';

class ExampleBlockWidget extends StatefulWidget {
  const ExampleBlockWidget({super.key, required this.block, required this.chapterColor});

  final ExampleBlock block;
  final Color chapterColor;

  @override
  State<ExampleBlockWidget> createState() => _ExampleBlockWidgetState();
}

class _ExampleBlockWidgetState extends State<ExampleBlockWidget> {
  bool _showAnswer = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: widget.chapterColor.withAlpha(80)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ヘッダー
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: widget.chapterColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Text(
              widget.block.number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
          // 問題文
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              widget.block.question,
              style: const TextStyle(fontSize: 14, height: 1.7),
            ),
          ),
          // 解答ボタン / 解答欄
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: _showAnswer
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.green[300]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '【解答】',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Color(0xFF0F6E56),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.block.answer,
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '【解説】',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.block.explanation,
                              style: const TextStyle(fontSize: 13, height: 1.7),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => setState(() => _showAnswer = false),
                        child: const Text('閉じる'),
                      ),
                    ],
                  )
                : SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => setState(() => _showAnswer = true),
                      child: const Text('解答・解説を見る'),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
