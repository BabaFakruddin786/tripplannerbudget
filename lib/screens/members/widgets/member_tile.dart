import 'package:flutter/material.dart';
import '../../../models/member_model.dart';

class MemberTile extends StatelessWidget {
  final Member member;

  const MemberTile({
    super.key,
    required this.member,
  });

  Color _avatarColor(String name) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.purple,
      Colors.orange,
      Colors.teal,
      Colors.indigo,
    ];
    return colors[name.hashCode % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

        /// 🔹 Avatar
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: _avatarColor(member.name),
          child: Text(
            member.name.substring(0, 1).toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),

        /// 🔹 Name
        title: Text(
          member.name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),

        /// 🔹 Subtitle (future-ready)
        subtitle: const Text(
          'Tap to view details',
          style: TextStyle(fontSize: 12),
        ),

        trailing: const Icon(
          Icons.chevron_right,
          size: 20,
          color: Colors.grey,
        ),
      ),
    );
  }
}