import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/expense_model.dart';
import '../../providers/expense_provider.dart';
import '../../providers/member_provider.dart';
import 'add_expense_screen.dart';

import 'widgets/expense_card.dart';
import 'widgets/expense_filter_bar.dart';
import 'widgets/expense_empty_state.dart';

class ExpenseListScreen extends ConsumerStatefulWidget {
  final int tripId;
  const ExpenseListScreen({super.key, required this.tripId});

  @override
  ConsumerState<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends ConsumerState<ExpenseListScreen> {
  int? selectedMemberId;
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final expenses = ref.watch(expenseProvider(widget.tripId));
    final members = ref.watch(memberProvider(widget.tripId));

    final memberMap = {for (final m in members) m.id!: m};

    List<Expense> filtered =
        expenses.where((e) {
          final matchesMember =
              selectedMemberId == null || e.paidByMemberId == selectedMemberId;

          final matchesSearch = e.title.toLowerCase().contains(
            searchText.toLowerCase(),
          );

          return matchesMember && matchesSearch;
        }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              final result = await showSearch(
                context: context,
                delegate: _ExpenseSearchDelegate(),
              );
              if (result != null) {
                setState(() => searchText = result);
              }
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddExpenseScreen(tripId: widget.tripId),
            ),
          );
        },
      ),

      body: Column(
        children: [
          /// Filter bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: ExpenseFilterBar(
              members: members,
              selectedMemberId: selectedMemberId,
              onChanged: (id) {
                setState(() => selectedMemberId = id);
              },
            ),
          ),

          /// List
          Expanded(
            child:
                filtered.isEmpty
                    ? const ExpenseEmptyState()
                    : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        final expense = filtered[i];
                        final member = memberMap[expense.paidByMemberId];

                        return ExpenseCard(
                          expense: expense,
                          memberName: member?.name ?? 'Unknown',
                          onEdit: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Edit expense coming soon'),
                              ),
                            );
                          },
                          onDelete: () {
                            ref
                                .read(expenseProvider(widget.tripId).notifier)
                                .deleteExpense(expense.id!);
                          },
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}

//
// 🔍 Search
//
class _ExpenseSearchDelegate extends SearchDelegate<String> {
  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, ''),
  );

  @override
  Widget buildResults(BuildContext context) {
    close(context, query);
    return const SizedBox();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text('Search "$query"'),
    );
  }
}
