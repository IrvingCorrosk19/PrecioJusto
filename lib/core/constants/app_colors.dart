import 'package:flutter/material.dart';
import 'package:presupuesto/domain/services/budget_service.dart';

Color statusColor(BudgetStatus status) {
  switch (status) {
    case BudgetStatus.ok:
      return Colors.green;
    case BudgetStatus.warning:
      return Colors.orange;
    case BudgetStatus.danger:
      return Colors.red;
  }
}

