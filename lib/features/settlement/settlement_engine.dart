import '../../models/member_model.dart';
import '../../models/expense_model.dart';

class Settlement {
  final String from;
  final String to;
  final double amount;

  Settlement({
    required this.from,
    required this.to,
    required this.amount,
  });
}

class SettlementEngine {
  static List<Settlement> calculate({
    required List<Member> members,
    required List<Expense> expenses,
  }) {
    final memberCount = members.length;
    final Map<int, double> paidMap = {};

    double total = 0;

    for (final e in expenses) {
      total += e.amount;
      paidMap[e.paidByMemberId] =
          (paidMap[e.paidByMemberId] ?? 0) + e.amount;
    }

    final equalShare = total / memberCount;

    final List<_Balance> balances = members.map((m) {
      final paid = paidMap[m.id] ?? 0;
      return _Balance(
        name: m.name,
        balance: paid - equalShare,
      );
    }).toList();

    final debtors =
        balances.where((b) => b.balance < 0).toList();
    final creditors =
        balances.where((b) => b.balance > 0).toList();

    final List<Settlement> settlements = [];

    int i = 0, j = 0;

    while (i < debtors.length && j < creditors.length) {
      final debtor = debtors[i];
      final creditor = creditors[j];

      final double amount =
          (-debtor.balance).clamp(0, creditor.balance);

      settlements.add(
        Settlement(
          from: debtor.name,
          to: creditor.name,
          amount: amount,
        ),
      );

      debtor.balance += amount;
      creditor.balance -= amount;

      if (debtor.balance == 0) i++;
      if (creditor.balance == 0) j++;
    }

    return settlements;
  }
}

class _Balance {
  final String name;
  double balance;

  _Balance({required this.name, required this.balance});
}