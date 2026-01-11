import 'package:flutter/material.dart';
import 'package:presupuesto/domain/services/savings_service.dart';

class SavingsProvider extends ChangeNotifier {
  final SavingsService _service;

  double _monthlySavings = 0.0;
  bool _isLoading = false;

  SavingsProvider(this._service);

  double get monthlySavings => _monthlySavings;
  bool get isLoading => _isLoading;

  Future<void> load({
    required String yearMonth,
    required String zone,
  }) async {
    _isLoading = true;
    notifyListeners();

    _monthlySavings = await _service.calculateMonthlySavings(
      yearMonth: yearMonth,
      zone: zone,
    );

    _isLoading = false;
    notifyListeners();
  }

  void reset() {
    _monthlySavings = 0.0;
    _isLoading = false;
    notifyListeners();
  }
}

