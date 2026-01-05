import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskDialog extends StatefulWidget {
  final String? initialTitle;
  final String? initialDescription;
  final Priority? initialPriority;
  final bool isEditing;
  final Function(String, String, Priority) onSave;

  const TaskDialog({
    super.key,
    this.initialTitle,
    this.initialDescription,
    this.initialPriority,
    this.isEditing = false,
    required this.onSave,
  });

  @override
  State<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends State<TaskDialog> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  Priority _priority = Priority.medium;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.initialTitle ?? '');
    _descriptionController =
        TextEditingController(text: widget.initialDescription ?? '');
    _priority = widget.initialPriority ?? Priority.medium;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.isEditing ? 'แก้ไข Task' : 'เพิ่ม Task'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 12),
          DropdownButton<Priority>(
            value: _priority,
            onChanged: (value) {
              if (value != null) {
                setState(() => _priority = value);
              }
            },
            items: Priority.values.map((p) {
              return DropdownMenuItem(
                value: p,
                child: Text(p.label),
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('ยกเลิก'),
        ),
        ElevatedButton(
          onPressed: () {
            widget.onSave(
              _titleController.text,
              _descriptionController.text,
              _priority,
            );
            Navigator.pop(context);
          },
          child: const Text('บันทึก'),
        ),
      ],
    );
  }
}
