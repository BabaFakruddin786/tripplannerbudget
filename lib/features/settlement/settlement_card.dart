import 'package:flutter/material.dart';
import 'package:travel_expense_app/models/settlement_model.dart';

class SettlementCard extends StatelessWidget {
  final Settlement settlement;
  final VoidCallback onToggle;
  final VoidCallback? onReminder;

  const SettlementCard({
    super.key,
    required this.settlement,
    required this.onToggle,
    this.onReminder,
  });

  @override
  Widget build(BuildContext context) {
    final isSettled = settlement.isSettled;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSettled
            ? const Color(0xFFE8F5E9)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isSettled
                ? Colors.green.withOpacity(0.2)
                : Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: isSettled
              ? Colors.green
              : Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// WHO PAYS WHOM
          Row(
            children: [
              _Avatar(settlement.fromName),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "${settlement.fromName} pays ${settlement.toName}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
              _StatusChip(isSettled),
            ],
          ),

          const SizedBox(height: 12),

          /// AMOUNT
          Text(
            "₹ ${settlement.amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isSettled
                  ? Colors.green.shade700
                  : Colors.black,
            ),
          ),

          const SizedBox(height: 12),

          /// ACTIONS
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: onToggle,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSettled
                      ? Colors.grey
                      : Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: Icon(
                  isSettled
                      ? Icons.undo
                      : Icons.check_circle,
                ),
                label: Text(
                  isSettled ? "Undo" : "Mark Settled",
                ),
              ),
              const SizedBox(width: 12),
              if (!isSettled && onReminder != null)
                TextButton.icon(
                  onPressed: onReminder,
                  icon: const Icon(Icons.send),
                  label: const Text("Send Reminder"),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String name;

  const _Avatar(this.name);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: Colors.blueGrey.shade100,
      child: Text(
        name[0].toUpperCase(),
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool settled;

  const _StatusChip(this.settled);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: settled
            ? Colors.green.shade100
            : Colors.orange.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        settled ? "Settled" : "Pending",
        style: TextStyle(
          color: settled
              ? Colors.green.shade700
              : Colors.orange.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
