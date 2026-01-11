import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:presupuesto/presentation/providers/budget_provider.dart';
import 'package:presupuesto/presentation/providers/savings_provider.dart';
import 'package:presupuesto/domain/services/budget_service.dart';
import 'package:presupuesto/domain/services/savings_service.dart';
import 'package:presupuesto/data/repositories/budget_repository.dart';
import 'package:presupuesto/data/repositories/expense_repository.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/data/repositories/observed_product_repository.dart';
import 'package:presupuesto/domain/services/onboarding_service.dart';
import 'package:presupuesto/domain/services/price_monitor_service.dart';
import 'package:presupuesto/domain/services/zone_ranking_service.dart';
import 'package:presupuesto/domain/services/product_suggestion_service.dart';
import 'package:presupuesto/presentation/widgets/zone_ranking_card.dart';
import 'package:presupuesto/presentation/widgets/product_suggestions_card.dart';
import 'package:presupuesto/presentation/widgets/savings_chart.dart';
import 'package:presupuesto/presentation/widgets/beta_notice_banner.dart';
import 'package:presupuesto/data/repositories/monthly_savings_repository.dart';
import 'package:presupuesto/domain/services/savings_history_service.dart';
import 'package:presupuesto/presentation/screens/feedback_screen.dart';
import 'package:presupuesto/core/config/app_flags.dart';
import 'package:presupuesto/presentation/screens/add_expense_screen.dart';
import 'package:presupuesto/presentation/screens/prices_list_screen.dart';
import 'package:presupuesto/presentation/screens/zone_settings_screen.dart';
import 'package:presupuesto/presentation/screens/observed_products_screen.dart';
import 'package:presupuesto/core/constants/app_colors.dart';
import 'package:presupuesto/core/utils/budget_messages.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _userZone;
  List<Map<String, dynamic>> _zoneRanking = [];
  bool _isLoadingRanking = false;
  List<Map<String, dynamic>> _productSuggestions = [];
  bool _isLoadingSuggestions = false;
  List<Map<String, dynamic>> _savingsHistory = [];
  bool _isLoadingHistory = false;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    final yearMonth = DateFormat('yyyy-MM').format(now);

    // Cargar estado inicial del presupuesto
    Future.microtask(() {
      context.read<BudgetProvider>().loadCurrentBudget(
            month: now.month,
            year: now.year,
            yearMonth: yearMonth,
          );
      
      // Cargar ahorros estimados si hay zona configurada
      _loadSavings(yearMonth);
      
      // Sincronizar y cargar historial de ahorros
      _loadSavingsHistory(yearMonth);
    });

    // Cargar zona del usuario
    _loadZone();

    // Verificar precios observados al abrir la app
    _checkPriceAlerts();

    // Cargar ranking de zona
    _loadZoneRanking();

    // Cargar sugerencias de productos
    _loadProductSuggestions();
  }

  Future<void> _checkPriceAlerts() async {
    // Verificar productos observados en busca de ofertas (fire-and-forget)
    final observedRepo = ObservedProductRepository();
    final priceRepo = ProductPriceRepository();
    final priceMonitor = PriceMonitorService(observedRepo, priceRepo);
    
    priceMonitor.checkPrices(); // fire-and-forget, no bloquea la UI
  }

  Future<void> _loadZone() async {
    final service = OnboardingService();
    final zone = await service.getZone();
    if (!mounted) return;
    setState(() => _userZone = zone);
    
    // Recargar ahorros si se configuró la zona
    if (zone != null && zone.isNotEmpty) {
      final now = DateTime.now();
      final yearMonth = DateFormat('yyyy-MM').format(now);
      _loadSavings(yearMonth);
    }
  }

  Future<void> _loadSavings(String yearMonth) async {
    final zone = await OnboardingService().getZone();
    if (zone == null || zone.isEmpty) return;
    
    final savingsProvider = context.read<SavingsProvider>();
    await savingsProvider.load(yearMonth: yearMonth, zone: zone);
  }

  Future<void> _loadSavingsHistory(String currentYearMonth) async {
    final zone = await OnboardingService().getZone();
    if (zone == null || zone.isEmpty) return;

    setState(() => _isLoadingHistory = true);

    // Sincronizar el mes actual
    final savingsService = SavingsService(
      ExpenseRepository(),
      ProductPriceRepository(),
    );
    final historyService = SavingsHistoryService(
      savingsService,
      MonthlySavingsRepository(),
    );

    await historyService.syncMonth(
      yearMonth: currentYearMonth,
      zone: zone,
    );

    // Cargar historial completo
    final historyRepo = MonthlySavingsRepository();
    final history = await historyRepo.getAll();

    setState(() {
      _savingsHistory = history;
      _isLoadingHistory = false;
    });
  }

  Future<void> _loadZoneRanking() async {
    final zone = await OnboardingService().getZone();
    if (zone == null || zone.isEmpty) return;

    setState(() => _isLoadingRanking = true);

    final priceRepo = ProductPriceRepository();
    final rawRanking = await priceRepo.getZoneRanking(zone: zone);

    final rankingService = ZoneRankingService();
    final ranking = rankingService.buildRanking(rawRanking);

    setState(() {
      _zoneRanking = ranking;
      _isLoadingRanking = false;
    });
  }

  Future<void> _loadProductSuggestions() async {
    final zone = await OnboardingService().getZone();
    if (zone == null || zone.isEmpty) return;

    setState(() => _isLoadingSuggestions = true);

    final priceRepo = ProductPriceRepository();
    final rawSuggestions = await priceRepo.getHighVarianceProducts(zone: zone);

    // Filtrar productos que ya están siendo vigilados
    final observedRepo = ObservedProductRepository();
    final filtered = <Map<String, dynamic>>[];

    for (final item in rawSuggestions) {
      final productName = item['product_name'] as String;
      final isObserved = await observedRepo.isObserved(
        productName: productName,
        zone: zone,
      );

      if (!isObserved) {
        filtered.add(item);
      }
    }

    final suggestionService = ProductSuggestionService();
    final suggestions = suggestionService.buildSuggestions(filtered);

    setState(() {
      _productSuggestions = suggestions;
      _isLoadingSuggestions = false;
    });
  }

  Future<void> _observeProduct(String productName) async {
    final zone = await OnboardingService().getZone();
    if (zone == null || zone.isEmpty) return;

    final observedRepo = ObservedProductRepository();
    await observedRepo.observeProduct(
      productName: productName,
      zone: zone,
    );

    // Recargar sugerencias (remover el producto agregado)
    await _loadProductSuggestions();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Ahora estás vigilando $productName'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Mi Presupuesto'),
            if (_userZone != null)
              Text(
                'Zona: $_userZone',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.white70),
              ),
          ],
        ),
        actions: [
          if (AppFlags.enableFeedback && AppFlags.isBeta)
            IconButton(
              icon: const Icon(Icons.feedback_outlined),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FeedbackScreen(),
                  ),
                );
              },
              tooltip: 'Enviar feedback',
            ),
          IconButton(
            icon: const Icon(Icons.visibility),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ObservedProductsScreen(),
                ),
              );
            },
            tooltip: 'Productos vigilados',
          ),
          IconButton(
            icon: const Icon(Icons.location_on),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ZoneSettingsScreen(),
                ),
              );
            },
            tooltip: 'Configurar zona',
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PricesListScreen(),
                ),
              );
            },
            tooltip: 'Ver precios',
          ),
        ],
      ),
      body: Column(
        children: [
          const BetaNoticeBanner(),
          Expanded(
            child: Consumer<BudgetProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (provider.currentBudget == null) {
                  return _EmptyBudgetState();
                }

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                _BudgetSummaryCard(provider),
                const SizedBox(height: 24),
                _ProgressBar(provider),
                const SizedBox(height: 24),
                Consumer<SavingsProvider>(
                  builder: (context, savingsProvider, _) {
                    if (savingsProvider.isLoading) {
                      return const SizedBox.shrink();
                    }
                    return _SavingsCard(amount: savingsProvider.monthlySavings);
                  },
                ),
                if (!_isLoadingRanking && _zoneRanking.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  ZoneRankingCard(ranking: _zoneRanking),
                ],
                if (!_isLoadingSuggestions && _productSuggestions.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  ProductSuggestionsCard(
                    suggestions: _productSuggestions,
                    onObserve: _observeProduct,
                  ),
                ],
                if (!_isLoadingHistory && _savingsHistory.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  SavingsChart(data: _savingsHistory),
                ],
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddExpenseScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _BudgetSummaryCard extends StatelessWidget {
  final BudgetProvider provider;

  const _BudgetSummaryCard(this.provider);

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'es_PA', symbol: 'B/.');

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Presupuesto Mensual',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Text(
              currency.format(provider.remaining),
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(
                    color: statusColor(provider.status),
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Restante',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Text(
              budgetMessage(provider.status),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _MetricItem(
                  label: 'Gastado',
                  value: currency.format(provider.totalSpent),
                ),
                _MetricItem(
                  label: '% Usado',
                  value: '${provider.usagePercentage.toStringAsFixed(1)}%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final BudgetProvider provider;

  const _ProgressBar(this.provider);

  @override
  Widget build(BuildContext context) {
    final progress = (provider.usagePercentage / 100).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Uso del presupuesto'),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          color: statusColor(provider.status),
          backgroundColor: Colors.grey.shade300,
          minHeight: 10,
        ),
      ],
    );
  }
}

class _MetricItem extends StatelessWidget {
  final String label;
  final String value;

  const _MetricItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}


class _SavingsCard extends StatelessWidget {
  final double amount;

  const _SavingsCard({required this.amount});

  @override
  Widget build(BuildContext context) {
    if (amount <= 0) return const SizedBox.shrink();

    return Card(
      color: Colors.green.shade50,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.savings, color: Colors.green, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ahorro estimado este mes',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'B/. ${amount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'vs precio promedio en tu zona',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyBudgetState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.account_balance_wallet_outlined, size: 64),
            const SizedBox(height: 16),
            const Text(
              'Configura tu presupuesto mensual\npara empezar a controlar tus gastos',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                // Navegar a pantalla de configurar presupuesto (luego)
              },
              icon: const Icon(Icons.add),
              label: const Text('Configurar presupuesto'),
            ),
          ],
        ),
      ),
    );
  }
}

