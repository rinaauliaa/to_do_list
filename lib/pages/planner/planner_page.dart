import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../models/task.dart';

class PlannerPage extends StatelessWidget {
  const PlannerPage({super.key, required this.tasks});
  final List<StudyTask> tasks;
  @override
  Widget build(BuildContext context) {
    final planned = tasks.where((t) => t.planner).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const Text(
          'Study Planner',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Susun sesi belajar agar targetmu lebih terarah.',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.butter,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Row(
            children: [
              Icon(Icons.timer_outlined, size: 34),
              SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fokus hari ini',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text('Mulai sesi Pomodoro 25 menit'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        const Text(
          'Jadwal sesi',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (planned.isEmpty)
          const Padding(
            padding: EdgeInsets.all(25),
            child: Text(
              'Belum ada sesi belajar. Tandai tugas sebagai Planner saat menambahkan tugas.',
            ),
          )
        else
          ...planned.map(
            (t) => Card(
              elevation: 0,
              color: Colors.white,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.cream,
                  child: Icon(Icons.menu_book_rounded, color: AppColors.amber),
                ),
                title: Text(
                  t.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${t.time} · ${t.subject}'),
                trailing: const Icon(Icons.chevron_right_rounded),
              ),
            ),
          ),
      ],
    );
  }
}
