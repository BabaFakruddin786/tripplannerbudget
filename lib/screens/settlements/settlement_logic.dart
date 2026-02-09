import '../../models/expense_model.dart';
import '../../models/member_model.dart';

class Settlement {
  final int fromMemberId;
  final int toMemberId;
  final double amount;
  bool isPaid;

  Settlement({
    required this.fromMemberId,
    required this.toMemberId,
    required this.amount,
    this.isPaid = false,
  });
}
List<Settlement> calculateSettlements(
  List<Member> members,
  List<Expense> expenses,
) {
  if (members.isEmpty || expenses.isEmpty) return [];

  final totalExpense =
      expenses.fold<double>(0, (sum, e) => sum + e.amount);

  final perHead = totalExpense / members.length;

  /// total paid by each member
  final Map<int, double> paidMap = {
    for (final m in members) m.id!: 0,
  };

  for (final e in expenses) {
    paidMap[e.paidByMemberId] =
        (paidMap[e.paidByMemberId] ?? 0) + e.amount;
  }

  /// net balance (positive = should receive)
  final List<MapEntry<int, int>> creditors = [];
  final List<MapEntry<int, int>> debtors = [];

  paidMap.forEach((id, paid) {
    final balance = (paid - perHead).round();
    if (balance > 0) {
      creditors.add(MapEntry(id, balance));
    } else if (balance < 0) {
      debtors.add(MapEntry(id, -balance));
    }
  });

  final List<Settlement> settlements = [];

  int i = 0, j = 0;

  /// two-pointer settlement (optimal)
  while (i < debtors.length && j < creditors.length) {
    final debtor = debtors[i];
    final creditor = creditors[j];

    final pay = debtor.value < creditor.value
        ? debtor.value
        : creditor.value;

    settlements.add(
      Settlement(
        fromMemberId: debtor.key,
        toMemberId: creditor.key,
        amount: pay.toDouble(),
      ),
    );

    debtors[i] = MapEntry(debtor.key, debtor.value - pay);
    creditors[j] = MapEntry(creditor.key, creditor.value - pay);

    if (debtors[i].value == 0) i++;
    if (creditors[j].value == 0) j++;
  }

  return settlements;
}