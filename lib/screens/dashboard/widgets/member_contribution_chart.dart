import 'package:flutter/material.dart';
import '../../../models/expense_model.dart';
import '../../../models/member_model.dart';
import '../../../core/avatar_helper.dart';

class MemberContributionChart extends StatelessWidget {
  final List<Expense> expenses;
  final Map<int, Member> memberMap;

  const MemberContributionChart({
    super.key,
    required this.expenses,
    required this.memberMap,
  });

  @override
  Widget build(BuildContext context) {
    final Map<int, double> totals = {};

    for (final e in expenses) {
      totals[e.paidByMemberId] =
          (totals[e.paidByMemberId] ?? 0) + e.amount;
    }

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Member Contributions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...totals.entries.map((e) {
              final member = memberMap[e.key];

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor:
                          AvatarHelper.avatarColor(e.key),
                      child: Icon(
                        AvatarHelper.avatarIcon(e.key),
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(member?.name ?? 'Unknown')),
                    Text(
                      '₹${e.value.toStringAsFixed(0)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}