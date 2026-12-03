import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';
import '../models/task.dart';

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key, required this.date});
  final DateTime date;
  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final title = TextEditingController();
  final subject = TextEditingController(text: 'Tugas Harian');
  final time = TextEditingController(text: '10:00');
  bool planner = false;
  @override
  void dispose() {
    title.dispose();
    subject.dispose();
    time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
      left: 20,
      right: 20,
      top: 22,
      bottom: MediaQuery.of(context).viewInsets.bottom + 20,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tambah tugas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        const SizedBox(height: 14),
        TextField(
          controller: title,
          decoration: const InputDecoration(
            labelText: 'Judul tugas',
            prefixIcon: Icon(Icons.task_alt),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: subject,
          decoration: const InputDecoration(
            labelText: 'Kategori / mata pelajaran',
            prefixIcon: Icon(Icons.book_outlined),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: time,
                decoration: const InputDecoration(
                  labelText: 'Jam deadline',
                  prefixIcon: Icon(Icons.schedule),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              children: [
                const Text('Planner'),
                Switch(
                  value: planner,
                  onChanged: (v) => setState(() => planner = v),
                  activeColor: AppColors.butterDark,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {
            if (title.text.trim().isEmpty) return;
            Navigator.pop(
              context,
              StudyTask(
                title: title.text.trim(),
                subject: subject.text.trim(),
                time: time.text.trim(),
                date: widget.date,
                planner: planner,
              ),
            );
          },
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.butter,
            foregroundColor: AppColors.text,
          ),
          child: const Text('Simpan tugas'),
        ),
      ],
    ),
  );
}
