import 'package:flutter/material.dart';
import '../../../models/member_model.dart';

class ExpenseFilterBar extends StatelessWidget {
  final List<Member> members;
  final int? selectedMemberId;
  final ValueChanged<int?> onChanged;

  const ExpenseFilterBar({
    super.key,
    required this.members,
    required this.selectedMemberId,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _Chip(
            label: 'All',
            selected: selectedMemberId == null,
            onTap: () => onChanged(null),
          ),
          ...members.map(
            (m) => _Chip(
              label: m.name,
              selected: selectedMemberId == m.id,
              onTap: () => onChanged(m.id),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}