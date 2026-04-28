import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProgressPage extends StatelessWidget {
  const UserProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Progress",
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24)),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A5ACD), Color(0xFF9370DB), Color(0xFFBA55D3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        // 🔥 Real-time stream — updates instantly when trainer writes
        stream: FirebaseFirestore.instance
            .collection('progress')
            .doc(uid)
            .collection('entries')
            .orderBy('date', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          final entries = snapshot.data!.docs;

          if (entries.isEmpty) {
            return const Center(
              child: Text('No progress logged yet.\nYour trainer will add updates here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16)),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final data = entries[index].data() as Map<String, dynamic>;
              final date = (data['date'] as Timestamp).toDate();
              final addedBy = data['addedBy'] ?? 'trainer';

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 0,
                color: const Color(0xFFF8F9FF),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date + who added it
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${date.day}/${date.month}/${date.year}',
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: Color(0xFF6A5ACD)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: addedBy == 'trainer'
                                  ? Colors.deepPurple.withOpacity(0.1)
                                  : Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              addedBy == 'trainer' ? 'By Trainer' : 'Self-logged',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: addedBy == 'trainer'
                                      ? Colors.deepPurple
                                      : Colors.green[700]),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Metrics row
                      Row(
                        children: [
                          _MetricChip(
                              label: 'Weight',
                              value: '${data['weight'] ?? '--'} kg'),
                          const SizedBox(width: 8),
                          _MetricChip(
                              label: 'Body Fat',
                              value: '${data['bodyFat'] ?? '--'}%'),
                        ],
                      ),
                      // Notes
                      if (data['notes'] != null && data['notes'].isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text(data['notes'],
                            style: TextStyle(
                                color: Colors.grey[700], fontSize: 14)),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      // 🔥 Floating button to log your own entry
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showLogDialog(context, uid),
        backgroundColor: const Color(0xFF6A5ACD),
        icon: const Icon(Icons.add, color: Colors.white),
        label:
        const Text('Log Progress', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showLogDialog(BuildContext context, String uid) {
    final weightCtrl = TextEditingController();
    final fatCtrl = TextEditingController();
    final notesCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Log Today\'s Progress',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            TextField(
                controller: weightCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Weight (kg)')),
            TextField(
                controller: fatCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Body Fat %')),
            TextField(
                controller: notesCtrl,
                decoration: const InputDecoration(labelText: 'Notes')),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A5ACD),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                onPressed: () async {
                  // 🔥 Write to Firestore — StreamBuilder above updates instantly
                  await FirebaseFirestore.instance
                      .collection('progress')
                      .doc(uid)
                      .collection('entries')
                      .add({
                    'date': Timestamp.now(),
                    'weight': double.tryParse(weightCtrl.text),
                    'bodyFat': double.tryParse(fatCtrl.text),
                    'notes': notesCtrl.text,
                    'addedBy': 'user',
                  });
                  Navigator.pop(context);
                },
                child: const Text('Save',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  final String label;
  final String value;
  const _MetricChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFF6A5ACD), Color(0xFF9370DB)]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 16)),
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}