import 'package:flutter/material.dart';
import 'package:presupuesto/domain/services/user_preferences_service.dart';

class ZoneSettingsScreen extends StatefulWidget {
  const ZoneSettingsScreen({super.key});

  @override
  State<ZoneSettingsScreen> createState() => _ZoneSettingsScreenState();
}

class _ZoneSettingsScreenState extends State<ZoneSettingsScreen> {
  final _controller = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentZone();
  }

  Future<void> _loadCurrentZone() async {
    final zone = await UserPreferencesService().getZone();
    if (zone != null) {
      _controller.text = zone;
    }
  }

  Future<void> _save() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() => _saving = true);

    await UserPreferencesService().saveZone(_controller.text);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Zona guardada correctamente'),
        duration: Duration(seconds: 2),
      ),
    );

    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi zona')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¿En qué zona compras normalmente?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Usaremos esta información para comparar precios cerca de ti.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Zona (ej: San Francisco)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const CircularProgressIndicator()
                    : const Text('Guardar zona'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

