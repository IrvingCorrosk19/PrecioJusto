import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:presupuesto/data/models/product_price.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/data/repositories/observed_product_repository.dart';
import 'package:presupuesto/domain/services/price_sync_service.dart';
import 'package:presupuesto/domain/services/user_preferences_service.dart';
import 'package:presupuesto/domain/services/price_monitor_service.dart';

class AddPriceScreen extends StatefulWidget {
  const AddPriceScreen({super.key});

  @override
  State<AddPriceScreen> createState() => _AddPriceScreenState();
}

class _AddPriceScreenState extends State<AddPriceScreen> {
  final _formKey = GlobalKey<FormState>();

  final _productController = TextEditingController();
  final _priceController = TextEditingController();
  final _supermarketController = TextEditingController();
  final _locationController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _productController.dispose();
    _priceController.dispose();
    _supermarketController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _savePrice() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // Usar zona del usuario si está configurada, sino usar la ingresada
    final userZone = await UserPreferencesService().getZone();
    final zone = userZone ?? _locationController.text.trim();

    final price = ProductPrice(
      productName: _productController.text.trim(),
      price: double.parse(_priceController.text),
      supermarket: _supermarketController.text.trim(),
      location: zone,
      date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      createdAt: DateTime.now().toIso8601String(),
    );

    final repository = ProductPriceRepository();
    await repository.insert(price);

    // Verificar si dispara alerta para productos observados
    final observedRepo = ObservedProductRepository();
    final priceMonitor = PriceMonitorService(observedRepo, repository);
    
    priceMonitor.checkProductAfterPriceAdded(
      productName: price.productName,
      zone: zone,
      newPrice: price.price,
    ); // fire-and-forget

    // Sincronizar en segundo plano (fire-and-forget)
    final syncService = PriceSyncService(repository);
    syncService.syncPending(); // no await

    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Precio guardado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar precio'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _productController,
                decoration: const InputDecoration(labelText: 'Producto'),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Ingresa el producto'
                        : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _priceController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration:
                    const InputDecoration(labelText: 'Precio (B/.)'),
                validator: (value) {
                  final parsed = double.tryParse(value ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Precio inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _supermarketController,
                decoration:
                    const InputDecoration(labelText: 'Supermercado'),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Ingresa el supermercado'
                        : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration:
                    const InputDecoration(labelText: 'Zona (ej: San Francisco)'),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Ingresa la zona'
                        : null,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _savePrice,
                  child: _isSaving
                      ? const CircularProgressIndicator()
                      : const Text('Guardar precio'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

