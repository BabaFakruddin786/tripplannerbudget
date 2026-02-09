import '../models/member_model.dart';
import 'app_database.dart';

class MemberRepository {
  Future<void> addMember(Member member) async {
    final db = await AppDatabase.instance;
    await db.insert('members', member.toMap());
  }

  Future<List<Member>> getMembers(int tripId) async {
    final db = await AppDatabase.instance;
    final result = await db.query(
      'members',
      where: 'trip_id = ?',
      whereArgs: [tripId],
    );
    return result.map((e) => Member.fromMap(e)).toList();
  }

  Future<void> deleteMember(int id) async {
    final db = await AppDatabase.instance;
    await db.delete('members', where: 'id = ?', whereArgs: [id]);
  }
}