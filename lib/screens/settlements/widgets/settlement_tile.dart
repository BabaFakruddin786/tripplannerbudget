import 'package:flutter/material.dart';
import '../../../models/member_model.dart';
import '../settlement_logic.dart';
class SettlementTile extends StatelessWidget {
  final Settlement settlement;
  final Map<int, Member> memberMap;
  final VoidCallback onTogglePaid;

  const SettlementTile({
    super.key,
    required this.settlement,
    required this.memberMap,
    required this.onTogglePaid,
  });

  @override
  Widget build(BuildContext context) {
    final fromName =
        memberMap[settlement.fromMemberId]?.name ?? 'Someone';
    final toName =
        memberMap[settlement.toMemberId]?.name ?? 'Someone';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: settlement.isPaid
            ? Colors.grey.shade200
            : Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: settlement.isPaid
              ? Colors.grey
              : Colors.green.shade300,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
                children: [
                  TextSpan(
                    text: fromName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const TextSpan(text: ' pays '),
                  TextSpan(
                    text: '₹${settlement.amount.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: settlement.isPaid
                          ? Colors.grey
                          : Colors.green,
                    ),
                  ),
                  const TextSpan(text: ' to '),
                  TextSpan(
                    text: toName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: Icon(
              settlement.isPaid
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color:
                  settlement.isPaid ? Colors.green : Colors.grey,
            ),
            onPressed: onTogglePaid,
          ),
        ],
      ),
    );
  }
}