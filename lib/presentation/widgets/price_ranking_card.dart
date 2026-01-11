import 'package:flutter/material.dart';

class PriceRankingCard extends StatelessWidget {
  final List<Map<String, dynamic>> ranking;

  const PriceRankingCard({super.key, required this.ranking});

  @override
  Widget build(BuildContext context) {
    if (ranking.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ranking en tu zona',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...ranking.asMap().entries.map((entry) {
              final index = entry.key + 1;
              final item = entry.value;
              final minPrice = (item['min_price'] as num).toDouble();
              final reports = item['reports'] as int;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                leading: CircleAvatar(
                  backgroundColor: index == 1
                      ? Colors.green
                      : index == 2
                          ? Colors.blue
                          : Colors.grey,
                  child: Text(
                    '$index',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  item['supermarket'] as String,
                  style: TextStyle(
                    fontWeight: index == 1 ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                subtitle: Text(
                  'B/. ${minPrice.toStringAsFixed(2)} • $reports ${reports == 1 ? 'reporte' : 'reportes'}',
                ),
              );
            }),
            const SizedBox(height: 8),
            Text(
              'Basado en reportes de usuarios. Puede variar por fecha y disponibilidad.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

