class Settlement {
  final int fromId;
  final String fromName;
  final int toId;
  final String toName;
  final double amount;
  bool isSettled;

  Settlement({
    required this.fromId,
    required this.fromName,
    required this.toId,
    required this.toName,
    required this.amount,
    this.isSettled = false,
  });
}