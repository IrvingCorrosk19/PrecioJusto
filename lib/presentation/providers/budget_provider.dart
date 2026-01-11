import 'package:flutter/material.dart';
import 'package:presupuesto/data/models/budget.dart';
import 'package:presupuesto/domain/services/budget_service.dart';

class BudgetProvider extends ChangeNotifier {
  final BudgetService _budgetService;

  BudgetProvider(this._budgetService);

  // =========================
  // STATE
  // =========================
  Budget? _currentBudget;
  double _totalSpent = 0.0;
  double _remaining = 0.0;
  double _usagePercentage = 0.0;
  BudgetStatus _status = BudgetStatus.ok;

  bool _isLoading = false;

  // =========================
  // GETTERS (READ-ONLY)
  // =========================
  Budget? get currentBudget => _currentBudget;
  double get totalSpent => _totalSpent;
  double get remaining => _remaining;
  double get usagePercentage => _usagePercentage;
  BudgetStatus get status => _status;
  bool get isLoading => _isLoading;

  // =========================
  // PUBLIC API
  // =========================

  /// Carga y calcula el estado del presupuesto del mes actual
  Future<void> loadCurrentBudget({
    required int month,
    required int year,
    required String yearMonth,
  }) async {
    _setLoading(true);

    _currentBudget = await _budgetService.getCurrentBudget(month, year);
    _totalSpent = await _budgetService.getTotalSpent(yearMonth);
    _remaining = await _budgetService.getRemainingBudget(
      month: month,
      year: year,
      yearMonth: yearMonth,
    );
    _usagePercentage = await _budgetService.getUsagePercentage(
      month: month,
      year: year,
      yearMonth: yearMonth,
    );
    _status = await _budgetService.getBudgetStatus(
      month: month,
      year: year,
      yearMonth: yearMonth,
    );

    _setLoading(false);
  }

  // =========================
  // INTERNAL
  // =========================
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

