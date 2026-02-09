import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/expense_model.dart';
import '../../models/member_model.dart';
import '../../providers/expense_provider.dart';
import '../../providers/member_provider.dart';

class AddExpenseScreen extends ConsumerStatefulWidget {
  final int tripId;

  const AddExpenseScreen({super.key, required this.tripId});

  @override
  ConsumerState<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends ConsumerState<AddExpenseScreen> {
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();

  Member? selectedMember;
  DateTime selectedDate = DateTime.now();
  String paymentMode = 'Cash';

  @override
  Widget build(BuildContext context) {
    final members = ref.watch(memberProvider(widget.tripId));

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Title
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: 'Expense title'),
            ),

            const SizedBox(height: 12),

            // Amount
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount'),
            ),

            const SizedBox(height: 12),

            // Paid by
            DropdownButtonFormField<Member>(
              value: selectedMember,
              hint: const Text('Paid by'),
              items: members
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text(m.name),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => selectedMember = value);
              },
            ),

            const SizedBox(height: 12),

            // Payment mode
            DropdownButtonFormField<String>(
              value: paymentMode,
              items: const [
                DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                DropdownMenuItem(value: 'Card', child: Text('Card')),
              ],
              onChanged: (value) {
                setState(() => paymentMode = value!);
              },
              decoration: const InputDecoration(labelText: 'Payment mode'),
            ),

            const SizedBox(height: 12),

            // Date picker
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'Date: ${selectedDate.toLocal().toString().split(' ')[0]}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),

            const Spacer(),

            // Save
            ElevatedButton(
              onPressed: _saveExpense,
              child: const Text('Save Expense'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void _saveExpense() {
    if (selectedMember == null ||
        _titleCtrl.text.isEmpty ||
        _amountCtrl.text.isEmpty) {
      return;
    }

    final expense = Expense(
      tripId: widget.tripId,
      title: _titleCtrl.text,
      amount: double.parse(_amountCtrl.text),
      paidByMemberId: selectedMember!.id!,
      date: selectedDate,
      paymentMode: paymentMode,
    );

    ref
        .read(expenseProvider(widget.tripId).notifier)
        .addExpense(expense);

    Navigator.pop(context);
  }
}