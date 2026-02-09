import '../models/expense_model.dart';
import '../models/member_model.dart';
import '../models/settlement_model.dart';

List<Settlement> calculateSettlements({
  required List<Member> members,
  required List<Expense> expenses,
}) {
  final Map<int, double> paidMap = {};
  final Map<int, String> memberNames = {};

  /// Prepare member maps
  for (final m in members) {
    paidMap[m.id!] = 0;
    memberNames[m.id!] = m.name;
  }

  final totalAmount =
      expenses.fold<double>(0, (sum, e) => sum + e.amount);

  final share =
      members.isEmpty ? 0 : totalAmount / members.length;

  /// Calculate paid amount per member
  for (final e in expenses) {
    paidMap[e.paidByMemberId] =
        (paidMap[e.paidByMemberId] ?? 0) + e.amount;
  }

  final creditors = <int, double>{};
  final debtors = <int, double>{};

  /// Split creditors & debtors
  paidMap.forEach((memberId, paid) {
    final balance = paid - share;

    if (balance > 0) {
      creditors[memberId] = balance;
    } else if (balance < 0) {
      debtors[memberId] = -balance;
    }
  });

  final List<Settlement> settlements = [];

  /// Generate settlements
  for (final debtor in debtors.entries) {
    double remainingDebt = debtor.value;

    for (final creditor in creditors.entries) {
      if (remainingDebt <= 0 || creditor.value <= 0) continue;

      final settleAmount =
          remainingDebt < creditor.value
              ? remainingDebt
              : creditor.value;

      settlements.add(
        Settlement(
          fromId: debtor.key,
          fromName: memberNames[debtor.key] ?? "Unknown",
          toId: creditor.key,
          toName: memberNames[creditor.key] ?? "Unknown",
          amount: settleAmount,
          isSettled: false, // ✅ NEW FIELD
        ),
      );

      creditors[creditor.key] =
          creditor.value - settleAmount;

      remainingDebt -= settleAmount;
    }
  }

  return settlements;
}