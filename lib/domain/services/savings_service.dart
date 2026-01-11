import 'package:presupuesto/data/repositories/expense_repository.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';

class SavingsService {
  final ExpenseRepository _expenseRepo;
  final ProductPriceRepository _priceRepo;

  SavingsService(this._expenseRepo, this._priceRepo);

  /// Calcula ahorro estimado del mes (vs precio promedio)
  /// Compara lo que pagó el usuario vs el precio promedio en su zona
  Future<double> calculateMonthlySavings({
    required String yearMonth,
    required String zone,
  }) async {
    final expenses = await _expenseRepo.getByMonth(yearMonth);

    double savings = 0.0;

    for (final expense in expenses) {
      // Solo calcular para gastos de supermercado
      if (expense.type != 'supermarket') continue;

      final stats = await _priceRepo.getSocialStats(
        productName: expense.description,
        zone: zone,
      );

      if (stats == null) continue;

      final avgPrice = (stats['avgPrice'] as num).toDouble();
      final paidPrice = expense.amount;

      // Solo contar si pagó menos que el promedio
      if (paidPrice < avgPrice) {
        savings += (avgPrice - paidPrice);
      }
    }

    return savings;
  }

  /// Calcula cuánto habría pagado comprando al precio promedio
  Future<double> calculateWouldHavePaid({
    required String yearMonth,
    required String zone,
  }) async {
    final expenses = await _expenseRepo.getByMonth(yearMonth);

    double total = 0.0;

    for (final expense in expenses) {
      if (expense.type != 'supermarket') continue;

      final stats = await _priceRepo.getSocialStats(
        productName: expense.description,
        zone: zone,
      );

      if (stats == null) {
        // Si no hay stats, usar el precio que pagó
        total += expense.amount;
        continue;
      }

      final avgPrice = (stats['avgPrice'] as num).toDouble();
      total += avgPrice;
    }

    return total;
  }

  /// Calcula cuánto pagó realmente
  Future<double> calculateActualPaid({
    required String yearMonth,
  }) async {
    final expenses = await _expenseRepo.getByMonth(yearMonth);
    return expenses
        .where((e) => e.type == 'supermarket')
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }
}

