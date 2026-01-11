import 'package:presupuesto/domain/services/budget_service.dart';

String budgetMessage(BudgetStatus status) {
  switch (status) {
    case BudgetStatus.ok:
      return 'Vas bien. Mantén el ritmo 👌';
    case BudgetStatus.warning:
      return 'Ojo, ya usaste gran parte de tu presupuesto ⚠️';
    case BudgetStatus.danger:
      return 'Cuidado, estás muy cerca del límite 🚨';
  }
}

