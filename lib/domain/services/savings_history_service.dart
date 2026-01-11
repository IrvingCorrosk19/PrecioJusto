import 'package:presupuesto/domain/services/savings_service.dart';
import 'package:presupuesto/data/repositories/monthly_savings_repository.dart';

/// Servicio que sincroniza el ahorro mensual calculado al historial
class SavingsHistoryService {
  final SavingsService _savingsService;
  final MonthlySavingsRepository _repo;

  SavingsHistoryService(this._savingsService, this._repo);

  /// Calcula y guarda el ahorro del mes en el historial
  Future<void> syncMonth({
    required String yearMonth,
    required String zone,
  }) async {
    final amount = await _savingsService.calculateMonthlySavings(
      yearMonth: yearMonth,
      zone: zone,
    );

    await _repo.upsert(
      yearMonth: yearMonth,
      amount: amount,
    );
  }
}

