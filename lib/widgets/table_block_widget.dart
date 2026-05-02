import 'package:flutter/material.dart';
import '../models/content_block.dart';
import '../theme/app_theme.dart';

class TableBlockWidget extends StatelessWidget {
  const TableBlockWidget({super.key, required this.block});

  final TableBlock block;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Table(
        border: TableBorder.all(color: Colors.grey[300]!, width: 0.5),
        defaultColumnWidth: const IntrinsicColumnWidth(),
        children: [
          TableRow(
            decoration: const BoxDecoration(color: AppTheme.surface),
            children: block.headers
                .map(
                  (h) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    child: Text(
                      h,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          ...block.rows.asMap().entries.map(
                (entry) => TableRow(
                  decoration: BoxDecoration(
                    color: entry.key.isEven ? Colors.white : Colors.grey[50],
                  ),
                  children: entry.value
                      .map(
                        (cell) => Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 7),
                          child: Text(cell, style: const TextStyle(fontSize: 13, height: 1.5)),
                        ),
                      )
                      .toList(),
                ),
              ),
        ],
      ),
    );
  }
}
