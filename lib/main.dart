import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:presupuesto/core/database/database_helper.dart';
import 'package:presupuesto/presentation/providers/budget_provider.dart';
import 'package:presupuesto/domain/services/budget_service.dart';
import 'package:presupuesto/data/repositories/budget_repository.dart';
import 'package:presupuesto/data/repositories/expense_repository.dart';
import 'package:presupuesto/data/repositories/product_price_repository.dart';
import 'package:presupuesto/domain/services/savings_service.dart';
import 'package:presupuesto/presentation/providers/savings_provider.dart';
import 'package:presupuesto/domain/services/onboarding_service.dart';
import 'package:presupuesto/core/notifications/local_notification_service.dart';
import 'package:presupuesto/presentation/screens/home_screen.dart';
import 'package:presupuesto/presentation/screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Validación: Inicializar base de datos
  try {
    await DatabaseHelper.instance.database;
    print('✅ Base de datos inicializada correctamente');
  } catch (e) {
    print('❌ Error al inicializar base de datos: $e');
    rethrow;
  }
  
  // Inicializar servicio de notificaciones locales
  await LocalNotificationService.init();
  
  // Verificar onboarding
  final onboardingService = OnboardingService();
  final completed = await onboardingService.isCompleted();
  
  runApp(MyApp(onboardingCompleted: completed));
}

class MyApp extends StatelessWidget {
  final bool onboardingCompleted;

  const MyApp({super.key, required this.onboardingCompleted});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => BudgetProvider(
            BudgetService(
              BudgetRepository(),
              ExpenseRepository(),
            ),
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SavingsProvider(
            SavingsService(
              ExpenseRepository(),
              ProductPriceRepository(),
            ),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Presupuesto - MVP',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: onboardingCompleted
            ? const HomeScreen()
            : const OnboardingScreen(),
      ),
    );
  }
}

