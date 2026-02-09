import 'package:flutter/material.dart';
import 'package:travel_expense_app/features/settlement/settlement_card.dart';
import 'package:travel_expense_app/models/settlement_model.dart';

class SettlementScreen extends StatefulWidget {
  final List settlements;

  const SettlementScreen({super.key, required this.settlements});

  @override
  State<SettlementScreen> createState() => _SettlementScreenState();
}

class _SettlementScreenState extends State<SettlementScreen> {
  void toggleSettlement(Settlement settlement) {
    setState(() {
      settlement.isSettled = !settlement.isSettled;
    });
  }

  void sendReminder(Settlement s) {
    // Future scope:
    // whatsapp://send?text=...
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Reminder sent to ${s.fromName}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pending =
        widget.settlements.where((e) => !e.isSettled).toList();
    final settled =
        widget.settlements.where((e) => e.isSettled).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text("Settlements"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (pending.isNotEmpty) ...[
            const _SectionTitle("Pending Settlements"),
            const SizedBox(height: 8),
            ...pending.map(
              (s) => SettlementCard(
                settlement: s,
                onToggle: () => toggleSettlement(s),
                onReminder: () => sendReminder(s),
              ),
            ),
          ],
          if (settled.isNotEmpty) ...[
            const SizedBox(height: 24),
            const _SectionTitle("Settled"),
            const SizedBox(height: 8),
            ...settled.map(
              (s) => SettlementCard(
                settlement: s,
                onToggle: () => toggleSettlement(s),
                onReminder: null,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}