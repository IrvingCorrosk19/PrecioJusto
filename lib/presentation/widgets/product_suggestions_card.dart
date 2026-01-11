import 'package:flutter/material.dart';

class ProductSuggestionsCard extends StatelessWidget {
  final List<Map<String, dynamic>> suggestions;
  final void Function(String product) onObserve;

  const ProductSuggestionsCard({
    super.key,
    required this.suggestions,
    required this.onObserve,
  });

  @override
  Widget build(BuildContext context) {
    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Card(
      color: Colors.orange.shade50,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_outline, color: Colors.orange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Productos que conviene vigilar',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Estos productos varían mucho de precio en tu zona',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            const SizedBox(height: 12),
            ...suggestions.map((item) {
              final product = item['product'] as String;
              final variation = item['variation'] as int;
              final reports = item['reports'] as int;

              return ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                leading: const Icon(Icons.trending_up, color: Colors.orange),
                title: Text(
                  product,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  'Variación ~$variation% ($reports reportes)',
                ),
                trailing: TextButton(
                  child: const Text('Vigilar'),
                  onPressed: () => onObserve(product),
                ),
              );
            }),
            const SizedBox(height: 8),
            Text(
              'Te avisaremos cuando encuentres mejor precio',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

