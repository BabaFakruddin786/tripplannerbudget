import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/member_provider.dart';
import '../../core/avatar_helper.dart';
import 'add_member_screen.dart';

class MembersScreen extends ConsumerWidget {
  final int tripId;

  const MembersScreen({super.key, required this.tripId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final members = ref.watch(memberProvider(tripId));

    return Scaffold(
      appBar: AppBar(title: Text('Members (${members.length})')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: members.length,
        itemBuilder: (_, i) {
          final m = members[i];

          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(bottom: 12),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: AvatarHelper.avatarColor(i),
                  child: Icon(
                    AvatarHelper.avatarIcon(i),
                    color: Colors.white,
                  ),
                ),
                title: Text(m.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    ref
                        .read(memberProvider(tripId).notifier)
                        .remove(m.id!);
                  },
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.person_add),
        label: const Text('Add Member'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddMemberScreen(tripId: tripId),
            ),
          );
        },
      ),
    );
  }
}