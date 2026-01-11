import 'package:flutter/material.dart';
import 'package:presupuesto/core/config/app_flags.dart';

/// Pantalla simple para recopilar feedback de usuarios beta
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _controller = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _sendFeedback() async {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escribe tu feedback')),
      );
      return;
    }

    setState(() => _isSending = true);

    // En beta simple, solo guardamos localmente o mostramos
    // En producción, esto iría a un backend
    final feedback = _controller.text.trim();

    // Por ahora, solo mostramos un mensaje
    // TODO: Enviar a backend o guardar localmente para revisar después

    await Future.delayed(const Duration(seconds: 1)); // Simular envío

    if (!mounted) return;

    setState(() => _isSending = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gracias por tu feedback. Lo revisaremos pronto.'),
        duration: Duration(seconds: 3),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enviar feedback'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tu opinión nos ayuda a mejorar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '¿Qué fue confuso? ¿Qué te sobró? ¿Qué esperabas que hiciera?',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: TextField(
                controller: _controller,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  hintText: 'Escribe tu feedback aquí...',
                  border: OutlineInputBorder(),
                ),
                textAlignVertical: TextAlignVertical.top,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSending ? null : _sendFeedback,
                child: _isSending
                    ? const CircularProgressIndicator()
                    : const Text('Enviar feedback'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

