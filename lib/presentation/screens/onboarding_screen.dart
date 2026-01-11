import 'package:flutter/material.dart';
import 'package:presupuesto/domain/services/onboarding_service.dart';
import 'package:presupuesto/presentation/screens/home_screen.dart';
import 'package:presupuesto/core/config/app_flags.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  final _zoneController = TextEditingController();
  final _onboardingService = OnboardingService();

  int _currentPage = 0;
  bool _saving = false;

  @override
  void dispose() {
    _pageController.dispose();
    _zoneController.dispose();
    super.dispose();
  }

  void _next() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<void> _finish() async {
    if (_zoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa tu zona')),
      );
      return;
    }

    setState(() => _saving = true);

    await _onboardingService.complete(
      zone: _zoneController.text.trim(),
    );

    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (index) => setState(() => _currentPage = index),
        children: [
          _WelcomeStep(onNext: _next),
          _ZoneStep(
            controller: _zoneController,
            onFinish: _finish,
            saving: _saving,
          ),
        ],
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  final VoidCallback onNext;

  const _WelcomeStep({required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Controla tu dinero\nmejor que nunca',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          const Text('• Registra gastos fácilmente'),
          const Text('• Escanea tickets'),
          const Text('• Compara precios en tu zona'),
          if (AppFlags.isBeta && AppFlags.showBetaNotice) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline,
                          size: 16, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'Versión beta',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Esta es una versión beta.\n'
                    'Tus datos se guardan localmente.\n'
                    'Queremos aprender contigo.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: onNext,
            child: const Text('Continuar'),
          ),
        ],
      ),
    );
  }
}

class _ZoneStep extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onFinish;
  final bool saving;

  const _ZoneStep({
    required this.controller,
    required this.onFinish,
    required this.saving,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '¿En qué zona compras normalmente?',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text(
            'Esto nos permite mostrarte precios cercanos a ti.',
          ),
          const SizedBox(height: 24),
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Zona (ej: San Francisco)',
            ),
          ),
          const SizedBox(height: 32),
          saving
              ? const CircularProgressIndicator()
              : ElevatedButton(
                  onPressed: onFinish,
                  child: const Text('Empezar'),
                ),
        ],
      ),
    );
  }
}

