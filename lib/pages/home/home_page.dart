import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../models/task.dart';
import '../../widgets/task_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.name,
    required this.tasks,
    required this.selected,
    required this.onDate,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
    required this.onNotifications,
  });
  final String name;
  final List<StudyTask> tasks;
  final DateTime selected;
  final ValueChanged<DateTime> onDate;
  final ValueChanged<StudyTask> onToggle, onDelete, onEdit;
  final VoidCallback onNotifications;
  @override
  Widget build(BuildContext context) {
    final days = List.generate(
      14,
      (i) => DateTime.now().add(Duration(days: i - 3)),
    );
    final visible = tasks
        .where(
          (t) =>
              t.date.year == selected.year &&
              t.date.month == selected.month &&
              t.date.day == selected.day,
        )
        .toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () {},
                child: const CircleAvatar(
                  backgroundColor: AppColors.butter,
                  child: Icon(Icons.person_rounded, color: AppColors.text),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selamat pagi,',
                      style: TextStyle(color: AppColors.muted),
                    ),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onNotifications,
                icon: const Badge(
                  smallSize: 8,
                  backgroundColor: AppColors.red,
                  child: Icon(Icons.notifications_none_rounded, size: 28),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          const Text(
            'Hari ini',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            'Tetap konsisten, sedikit demi sedikit.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 92,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) {
                final d = days[i];
                final active =
                    d.day == selected.day && d.month == selected.month;
                return GestureDetector(
                  onTap: () => onDate(d),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 55,
                    decoration: BoxDecoration(
                      color: active ? AppColors.butter : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: active ? AppColors.butter : AppColors.border,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          [
                            'Min',
                            'Sen',
                            'Sel',
                            'Rab',
                            'Kam',
                            'Jum',
                            'Sab',
                          ][d.weekday % 7],
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${d.day}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 28),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tugas hari ini',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              Text(
                '${visible.where((e) => e.done).length}/${visible.length} selesai',
                style: const TextStyle(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: Text(
                  'Belum ada tugas di tanggal ini.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ),
            )
          else
            ...visible.map(
              (t) => TaskCard(
                task: t,
                onToggle: () => onToggle(t),
                onDelete: () => onDelete(t),
                onEdit: () => onEdit(t),
              ),
            ),
        ],
      ),
    );
  }
}
