import 'package:flutter/material.dart';
import '../models/content_block.dart';
import '../theme/app_theme.dart';

class FormulaBlockWidget extends StatelessWidget {
  const FormulaBlockWidget({super.key, required this.block});

  final FormulaBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: const Border(
          left: BorderSide(color: AppTheme.primary, width: 3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            block.formula,
            style: const TextStyle(
              fontFamily: 'monospace',
              fontSize: 14,
              height: 1.8,
            ),
          ),
          if (block.explanation != null) ...[
            const SizedBox(height: 8),
            const Divider(height: 1),
            const SizedBox(height: 8),
            Text(
              block.explanation!,
              style: TextStyle(fontSize: 13, color: Colors.grey[700], height: 1.6),
            ),
          ],
        ],
      ),
    );
  }
}
