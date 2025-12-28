import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/note_model.dart';
import '../../utils/constants.dart';
import 'add_edit_note_screen.dart';

class NoteDetailScreen extends StatelessWidget {
  final Note note;

  const NoteDetailScreen({Key? key, required this.note}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Note Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _navigateToEdit(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              note.title,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // Meta Info Row
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // Category
                Chip(
                  avatar: const Icon(Icons.category, size: 16),
                  label: Text(note.category),
                  backgroundColor: Colors.blue.withOpacity(0.1),
                ),

                // Priority
                Chip(
                  avatar: Icon(
                    Icons.flag,
                    size: 16,
                    color: AppConstants.priorityColors[note.priority],
                  ),
                  label: Text(AppConstants.priorityLabels[note.priority]!),
                  backgroundColor: AppConstants.priorityColors[note.priority]!
                      .withOpacity(0.1),
                ),

                // Status
                Chip(
                  avatar: Icon(
                    note.isDone
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    size: 16,
                    color: note.isDone ? Colors.green : Colors.grey,
                  ),
                  label: Text(note.isDone ? 'Completed' : 'Pending'),
                  backgroundColor: note.isDone
                      ? Colors.green.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Content
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                note.content,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),

            const SizedBox(height: 24),

            // Timestamps
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildTimestampRow(
                    icon: Icons.access_time,
                    label: 'Created',
                    date: note.createdAt,
                  ),
                  const Divider(height: 24),
                  _buildTimestampRow(
                    icon: Icons.update,
                    label: 'Last Updated',
                    date: note.updatedAt,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimestampRow({
    required IconData icon,
    required String label,
    required DateTime date,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        Text(
          DateFormat('dd MMM yyyy, HH:mm').format(date),
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  void _navigateToEdit(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddEditNoteScreen(note: note)),
    );

    if (result == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }
}
