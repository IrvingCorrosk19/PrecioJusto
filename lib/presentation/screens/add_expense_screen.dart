import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:presupuesto/core/utils/ocr_helper.dart';
import 'package:presupuesto/core/utils/receipt_parser.dart';
import 'package:presupuesto/data/models/expense.dart';
import 'package:presupuesto/data/repositories/expense_repository.dart';
import 'package:presupuesto/presentation/providers/budget_provider.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _type = 'supermarket';
  DateTime _date = DateTime.now();

  bool _isSaving = false;
  bool _isScanning = false;

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _saveExpense() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final expense = Expense(
      amount: double.parse(_amountController.text),
      description: _descriptionController.text.trim(),
      type: _type,
      date: DateFormat('yyyy-MM-dd').format(_date),
      createdAt: DateTime.now().toIso8601String(),
    );

    await ExpenseRepository().insert(expense);

    // Refrescar presupuesto
    final now = DateTime.now();
    final yearMonth = DateFormat('yyyy-MM').format(now);

    await context.read<BudgetProvider>().loadCurrentBudget(
          month: now.month,
          year: now.year,
          yearMonth: yearMonth,
        );

    if (!mounted) return;
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gasto guardado correctamente'),
        duration: Duration(seconds: 2),
      ),
    );
    
    Navigator.pop(context);
  }

  Future<void> _scanReceipt() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);

    if (image == null) return;

    setState(() => _isScanning = true);

    try {
      final text = await OcrHelper.extractText(File(image.path));
      final amount = extractTotalAmount(text);

      if (amount != null) {
        _amountController.text = amount.toStringAsFixed(2);
        _descriptionController.text = 'Gasto desde ticket';
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ticket escaneado. Revisa los datos antes de guardar.'),
          duration: Duration(seconds: 3),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al escanear: ${e.toString()}'),
          duration: const Duration(seconds: 3),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isScanning = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agregar gasto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ElevatedButton.icon(
                icon: _isScanning
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.camera_alt),
                label: Text(_isScanning ? 'Escaneando...' : 'Escanear ticket'),
                onPressed: _isScanning ? null : _scanReceipt,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Monto (B/.)',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingresa un monto';
                  }
                  final parsed = double.tryParse(value);
                  if (parsed == null || parsed <= 0) {
                    return 'Monto inválido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingresa una descripción';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _type,
                items: const [
                  DropdownMenuItem(
                    value: 'supermarket',
                    child: Text('Supermercado'),
                  ),
                  DropdownMenuItem(
                    value: 'other',
                    child: Text('Otro'),
                  ),
                ],
                onChanged: (value) {
                  setState(() => _type = value!);
                },
                decoration: const InputDecoration(
                  labelText: 'Tipo de gasto',
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Fecha'),
                subtitle: Text(DateFormat('dd/MM/yyyy').format(_date)),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) {
                    setState(() => _date = picked);
                  }
                },
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _saveExpense,
                  child: _isSaving
                      ? const CircularProgressIndicator()
                      : const Text('Guardar gasto'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

