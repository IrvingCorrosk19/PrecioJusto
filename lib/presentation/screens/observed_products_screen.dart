import 'package:flutter/material.dart';
import 'package:presupuesto/data/models/observed_product.dart';
import 'package:presupuesto/data/repositories/observed_product_repository.dart';

class ObservedProductsScreen extends StatefulWidget {
  const ObservedProductsScreen({super.key});

  @override
  State<ObservedProductsScreen> createState() => _ObservedProductsScreenState();
}

class _ObservedProductsScreenState extends State<ObservedProductsScreen> {
  final _repo = ObservedProductRepository();
  late Future<List<ObservedProduct>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repo.getAll();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = _repo.getAll();
    });
  }

  Future<void> _remove(ObservedProduct item) async {
    await _repo.remove(item.id!);
    await _refresh();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Producto dejado de vigilar')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Productos vigilados'),
      ),
      body: FutureBuilder<List<ObservedProduct>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return const _EmptyState();
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = items[index];

              return Card(
                child: ListTile(
                  leading: const Icon(Icons.visibility),
                  title: Text(item.productName),
                  subtitle: Text('Zona: ${item.zone}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _remove(item),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.visibility_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No estás vigilando ningún producto',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'Busca productos y la app te avisará cuando bajen de precio.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

