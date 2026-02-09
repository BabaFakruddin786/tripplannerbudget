import 'package:flutter/material.dart';
import '../../../models/expense_model.dart';

class ExpenseCard extends StatelessWidget {
  final Expense expense;
  final String memberName;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ExpenseCard({
    super.key,
    required this.expense,
    required this.memberName,
    required this.onEdit,
    required this.onDelete,
  });

  IconData get categoryIcon {
    final title = expense.title.toLowerCase();
    if (title.contains('food')) return Icons.restaurant;
    if (title.contains('travel')) return Icons.directions_car;
    if (title.contains('hotel')) return Icons.hotel;
    if (title.contains('fuel')) return Icons.local_gas_station;
    return Icons.receipt_long;
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        color: Colors.red.shade400,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              /// Icon
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.blue.shade100,
                child: Icon(categoryIcon, color: Colors.blue),
              ),

              const SizedBox(width: 14),

              /// Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Paid by $memberName',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),

              /// Amount + Edit
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${expense.amount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, size: 18),
                    onPressed: onEdit,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}