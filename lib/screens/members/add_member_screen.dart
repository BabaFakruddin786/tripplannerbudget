import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/member_provider.dart';

class AddMemberScreen extends ConsumerStatefulWidget {
  final int tripId;

  const AddMemberScreen({super.key, required this.tripId});

  @override
  ConsumerState<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends ConsumerState<AddMemberScreen> {
  final _controller = TextEditingController();
  bool _loading = false;

  Future<void> _addMember() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() => _loading = true);

    await ref
        .read(memberProvider(widget.tripId).notifier)
        .add(_controller.text.trim()); // ✅ CORRECT METHOD

    setState(() => _loading = false);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Member')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// Avatar preview
            const CircleAvatar(
              radius: 36,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 36, color: Colors.white),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Member name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _loading ? null : _addMember,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Add Member'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}