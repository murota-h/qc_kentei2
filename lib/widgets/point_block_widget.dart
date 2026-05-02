import 'package:flutter/material.dart';
import '../models/content_block.dart';
import '../theme/app_theme.dart';

class PointBlockWidget extends StatelessWidget {
  const PointBlockWidget({super.key, required this.block});

  final PointBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: AppTheme.primaryLight,
        borderRadius: BorderRadius.all(Radius.circular(8)),
        border: Border(left: BorderSide(color: AppTheme.primary, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb, color: AppTheme.primary, size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  block.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppTheme.primaryDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(block.content, style: const TextStyle(fontSize: 14, height: 1.7)),
        ],
      ),
    );
  }
}

class CautionBlockWidget extends StatelessWidget {
  const CautionBlockWidget({super.key, required this.block});

  final CautionBlock block;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: Color(0xFFFFF8E1),
        borderRadius: BorderRadius.all(Radius.circular(8)),
        border: Border(left: BorderSide(color: AppTheme.warning, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber, color: AppTheme.warning, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(block.content, style: const TextStyle(fontSize: 14, height: 1.7)),
          ),
        ],
      ),
    );
  }
}
