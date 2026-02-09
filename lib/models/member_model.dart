class Member {
  final int? id;
  final int tripId;
  final String name;

  Member({
    this.id,
    required this.tripId,
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'trip_id': tripId,
      'name': name,
    };
  }

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      id: map['id'],
      tripId: map['trip_id'],
      name: map['name'],
    );
  }
}