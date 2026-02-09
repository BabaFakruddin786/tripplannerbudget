import 'package:flutter/material.dart';
import '../../../models/member_model.dart';

class MembersCard extends StatelessWidget {
  final List<Member> members;
  final VoidCallback onTap;

  const MembersCard({
    super.key,
    required this.members,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.group, color: Colors.white, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '${members.length} Members',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }
}