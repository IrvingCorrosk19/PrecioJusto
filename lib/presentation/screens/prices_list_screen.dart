import 'package:flutter/material.dart';
import 'package:presupuesto/data/models/product_price.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/data/repositories/observed_product_repository.dart';
import 'package:presupuesto/domain/services/price_sync_service.dart';
import 'package:presupuesto/domain/services/user_preferences_service.dart';
import 'package:presupuesto/presentation/screens/add_price_screen.dart';
import 'package:presupuesto/presentation/screens/zone_settings_screen.dart';
import 'package:presupuesto/presentation/widgets/price_social_card.dart';
import 'package:presupuesto/presentation/widgets/price_ranking_card.dart';

class PricesListScreen extends StatefulWidget {
  const PricesListScreen({super.key});

  @override
  State<PricesListScreen> createState() => _PricesListScreenState();
}

class _PricesListScreenState extends State<PricesListScreen> {
  final _repository = ProductPriceRepository();
  final _observedRepo = ObservedProductRepository();
  final _searchController = TextEditingController();

  List<ProductPrice> _prices = [];
  bool _isLoading = false;
  Map<String, dynamic>? _socialStats;
  List<Map<String, dynamic>> _ranking = [];
  String? _userZone;

  @override
  void initState() {
    super.initState();
    _loadUserZone();
    // Sync al abrir lista (fire-and-forget)
    PriceSyncService(_repository).syncPending(); // no await
    _search();
  }

  Future<void> _loadUserZone() async {
    final zone = await UserPreferencesService().getZone();
    setState(() {
      _userZone = zone;
    });
  }

  Future<void> _search() async {
    setState(() => _isLoading = true);

    final query = _searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        _prices = [];
        _socialStats = null;
        _isLoading = false;
      });
      return;
    }

    final result = await _repository.searchByProduct(query);

    // Si no hay zona configurada, no mostrar stats sociales ni ranking
    if (_userZone == null || _userZone!.isEmpty) {
      setState(() {
        _prices = result;
        _socialStats = null;
        _ranking = [];
        _isLoading = false;
      });
      return;
    }

    // 1) Backend-first para stats sociales
    Map<String, dynamic>? socialStats;
    final syncService = PriceSyncService(_repository);

    try {
      socialStats = await syncService.getSocialStatsRemote(
        productName: query,
        zone: _userZone!,
      );
    } catch (_) {
      socialStats = null;
    }

    // 2) Fallback local si backend falla o no tiene datos
    socialStats ??= await _repository.getSocialStats(
      productName: query,
      zone: _userZone!,
    );

    // 3) Obtener ranking por producto y zona
    final ranking = await _repository.getRankingByProductAndZone(
      productName: query,
      zone: _userZone!,
    );

    // 4) Si hay comparación social visible, marcar producto como observado
    if (socialStats != null && socialStats!['totalReports'] != null) {
      final totalReports = socialStats!['totalReports'] as int;
      if (totalReports > 0) {
        // Marcar automáticamente como observado (sin molestar al usuario)
        _observedRepo.observeProduct(
          productName: query,
          zone: _userZone!,
        );
      }
    }

    setState(() {
      _prices = result;
      _socialStats = socialStats;
      _ranking = ranking;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Precios'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPriceScreen()),
          );
          _search();
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Buscar producto',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (_) => _search(),
            ),
            const SizedBox(height: 16),
            if (_userZone == null || _userZone!.isEmpty)
              Card(
                color: Colors.orange.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Text(
                        'Configura tu zona para ver precios cerca de ti',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ZoneSettingsScreen(),
                            ),
                          );
                          await _loadUserZone();
                          _search(); // Refrescar búsqueda
                        },
                        icon: const Icon(Icons.location_on),
                        label: const Text('Configurar zona'),
                      ),
                    ],
                  ),
                ),
              ),
            // Orden visual: PriceSocialCard (contexto) → PriceRankingCard (decisión) → Lista individual (detalle)
            if (_userZone != null && _userZone!.isNotEmpty)
              if (_socialStats != null && !_isLoading) ...[
                PriceSocialCard(stats: _socialStats!),
                const SizedBox(height: 16),
              ],
            if (_userZone != null && _userZone!.isNotEmpty)
              if (_ranking.isNotEmpty && !_isLoading) ...[
                PriceRankingCard(ranking: _ranking),
                const SizedBox(height: 16),
              ],
            if (_isLoading)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_prices.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.price_change_outlined, size: 48),
                      SizedBox(height: 8),
                      Text(
                        'Aún no hay precios.\nAgrega el primero y empieza a comparar.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: _prices.length,
                  itemBuilder: (_, index) {
                    final price = _prices[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                            '${price.productName} - B/. ${price.price.toStringAsFixed(2)}'),
                        subtitle: Text(
                            '${price.supermarket} • ${price.location}'),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

