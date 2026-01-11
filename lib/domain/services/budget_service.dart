import 'package:presupuesto/data/models/budget.dart';
import 'package:presupuesto/data/repositories/budget_repository.dart';
import 'package:presupuesto/data/repositories/expense_repository.dart';

class BudgetService {
  final BudgetRepository _budgetRepository;
  final ExpenseRepository _expenseRepository;

  BudgetService(
    this._budgetRepository,
    this._expenseRepository,
  );

  /// Obtiene el presupuesto del mes actual
  Future<Budget?> getCurrentBudget(int month, int year) async {
    return await _budgetRepository.getByMonthYear(month, year);
  }

  /// Calcula el total gastado en el mes actual
  Future<double> getTotalSpent(String yearMonth) async {
    return await _expenseRepository.getTotalByMonth(yearMonth);
  }

  /// Calcula el presupuesto restante
  Future<double> getRemainingBudget({
    required int month,
    required int year,
    required String yearMonth,
  }) async {
    final budget = await getCurrentBudget(month, year);
    if (budget == null) return 0.0;

    final spent = await getTotalSpent(yearMonth);
    return budget.amount - spent;
  }

  /// Calcula el porcentaje usado del presupuesto (0–100)
  Future<double> getUsagePercentage({
    required int month,
    required int year,
    required String yearMonth,
  }) async {
    final budget = await getCurrentBudget(month, year);
    if (budget == null || budget.amount == 0) return 0.0;

    final spent = await getTotalSpent(yearMonth);
    return (spent / budget.amount) * 100;
  }

  /// Devuelve el estado del presupuesto
  /// OK        -> < 70%
  /// WARNING   -> 70% - 90%
  /// DANGER    -> > 90%
  Future<BudgetStatus> getBudgetStatus({
    required int month,
    required int year,
    required String yearMonth,
  }) async {
    final usage = await getUsagePercentage(
      month: month,
      year: year,
      yearMonth: yearMonth,
    );

    if (usage < 70) return BudgetStatus.ok;
    if (usage < 90) return BudgetStatus.warning;
    return BudgetStatus.danger;
  }
}

/// Estados semánticos del presupuesto
enum BudgetStatus {
  ok,
  warning,
  danger,
}

