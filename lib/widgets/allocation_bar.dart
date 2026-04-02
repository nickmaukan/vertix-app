import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AllocationBar extends StatelessWidget {
  final Map<String, double> segments;
  final int maxItems;

  const AllocationBar({
    super.key,
    required this.segments,
    this.maxItems = 4,
  });

  static const Map<String, Color> _colors = {
    'VTI': Color(0xFF1E88E5),
    'BND': Color(0xFF43A047),
    'VXUS': Color(0xFFFFA726),
    'CASH': Color(0xFF78909C),
  };

  Color _getColor(String ticker) {
    return _colors[ticker] ?? AppTheme.primary;
  }

  @override
  Widget build(BuildContext context) {
    final sortedEntries = segments.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final displayEntries = sortedEntries.take(maxItems).toList();
    final total = displayEntries.fold<double>(0, (sum, e) => sum + e.value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bar
        Container(
          height: 12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            color: Colors.grey.shade200,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Row(
              children: displayEntries.map((entry) {
                final width = (entry.value / 100) * MediaQuery.of(context).size.width * 0.8;
                return Container(
                  width: width,
                  color: _getColor(entry.key),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Legend
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: displayEntries.map((entry) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: _getColor(entry.key),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${entry.key} ${entry.value.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}
