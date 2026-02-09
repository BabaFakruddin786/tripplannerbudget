class Expense {
  final int? id;
  final int tripId;
  final String title;
  final double amount;
  final int paidByMemberId;
  final DateTime date;
  final String paymentMode;
  final String? note;
  final String? receiptPath;
  final DateTime createdAt;

  Expense({
    this.id,
    required this.tripId,
    required this.title,
    required this.amount,
    required this.paidByMemberId,
    required this.date,
    required this.paymentMode,
    this.note,
    this.receiptPath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // 🔁 DB → Object
  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      tripId: map['trip_id'],
      title: map['title'],
      amount: map['amount'],
      paidByMemberId: map['paid_by_member_id'],
      date: DateTime.parse(map['date']),
      paymentMode: map['payment_mode'] ?? '',
      note: map['note'],
      receiptPath: map['receipt_path'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  // 🔁 Object → DB
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'trip_id': tripId,
      'title': title,
      'amount': amount,
      'paid_by_member_id': paidByMemberId,
      'date': date.toIso8601String(),
      'payment_mode': paymentMode,
      'note': note,
      'receipt_path': receiptPath,
      'created_at': createdAt.toIso8601String(),
    };
  }
}