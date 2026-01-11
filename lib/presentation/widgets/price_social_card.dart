import 'package:flutter/material.dart';

class PriceSocialCard extends StatelessWidget {
  final Map<String, dynamic> stats;

  const PriceSocialCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Comparación en tu zona',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Más barato registrado en:',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              stats['cheapestStore'] as String,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Precio mínimo: B/. ${(stats['minPrice'] as num).toStringAsFixed(2)}',
            ),
            Text(
              'Promedio: B/. ${(stats['avgPrice'] as num).toStringAsFixed(2)}',
            ),
            if (stats['potentialSaving'] != null &&
                (stats['potentialSaving'] as num) > 0) ...[
              const SizedBox(height: 8),
              Text(
                'Diferencia registrada: '
                'B/. ${(stats['potentialSaving'] as num).toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                'Puede variar según fecha y disponibilidad',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Basado en ${stats['totalReports']} reportes',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

