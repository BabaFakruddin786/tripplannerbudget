import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/member_repository.dart';
import '../models/member_model.dart';

final memberProvider = StateNotifierProvider.family<
    MemberNotifier, List<Member>, int>((ref, tripId) {
  return MemberNotifier(tripId);
});

class MemberNotifier extends StateNotifier<List<Member>> {
  final int tripId;
  final _repo = MemberRepository();

  MemberNotifier(this.tripId) : super([]) {
    load();
  }

  Future<void> load() async {
    state = await _repo.getMembers(tripId);
  }

  Future<void> add(String name) async {
    await _repo.addMember(
      Member(tripId: tripId, name: name),
    );
    load();
  }

  Future<void> remove(int id) async {
    await _repo.deleteMember(id);
    load();
  }
}