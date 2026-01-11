import 'package:flutter/material.dart';

class ZoneRankingCard extends StatelessWidget {
  final List<Map<String, dynamic>> ranking;

  const ZoneRankingCard({super.key, required this.ranking});

  @override
  Widget build(BuildContext context) {
    if (ranking.isEmpty) return const SizedBox.shrink();

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Supermercados más económicos en tu zona',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...ranking.take(3).asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final avgPrice = item['avgPrice'] as double;
              final reports = item['reports'] as int;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                leading: CircleAvatar(
                  backgroundColor: index == 0
                      ? Colors.green
                      : index == 1
                          ? Colors.blue
                          : Colors.grey,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  item['supermarket'] as String,
                  style: TextStyle(
                    fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                subtitle: Text(
                  'Promedio: B/. ${avgPrice.toStringAsFixed(2)} ($reports reportes)',
                ),
              );
            }),
            const SizedBox(height: 8),
            Text(
              'Según datos agregados de tu zona. Puede variar por producto.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

