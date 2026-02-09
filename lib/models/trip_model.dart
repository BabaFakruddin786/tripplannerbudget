class Trip {
  final int? id;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final double budget;
  final String status;

  Trip({
    this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.budget,
    this.status = 'ACTIVE',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'start_date': startDate.toIso8601String(),
      'end_date': endDate.toIso8601String(),
      'budget': budget,
      'status': status,
    };
  }

  factory Trip.fromMap(Map<String, dynamic> map) {
    return Trip(
      id: map['id'],
      name: map['name'],
      startDate: DateTime.parse(map['start_date']),
      endDate: DateTime.parse(map['end_date']),
      budget: map['budget'],
      status: map['status'],
    );
  }
}