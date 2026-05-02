import 'package:flutter/material.dart';
import '../models/content_block.dart';

class TextBlockWidget extends StatelessWidget {
  const TextBlockWidget({super.key, required this.block});

  final TextBlock block;

  @override
  Widget build(BuildContext context) {
    return switch (block.style) {
      TextBlockStyle.h2 => Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(
            block.text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      TextBlockStyle.h3 => Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 2),
          child: Text(
            block.text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
      TextBlockStyle.body => Text(
          block.text,
          style: const TextStyle(fontSize: 15, height: 1.7),
        ),
      TextBlockStyle.bullet => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('• ', style: TextStyle(fontSize: 15)),
            Expanded(
              child: Text(
                block.text,
                style: const TextStyle(fontSize: 15, height: 1.7),
              ),
            ),
          ],
        ),
    };
  }
}
