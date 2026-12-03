import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../models/task.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key, required this.tasks});
  final List<StudyTask> tasks;
  @override
  Widget build(BuildContext context) {
    final done = tasks.where((t) => t.done).length;
    final total = tasks.isEmpty ? 1 : tasks.length;
    final percent = (done / total * 100).round();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Statistik',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            IconButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Laporan siap diekspor.')),
              ),
              icon: const Icon(Icons.ios_share_rounded),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Progress tugas',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 180,
                width: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: done / total,
                      strokeWidth: 24,
                      backgroundColor: const Color(0xFFEFECE1),
                      color: AppColors.butterDark,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$percent%',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'selesai',
                          style: TextStyle(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    '$done Selesai',
                    style: const TextStyle(
                      color: AppColors.mint,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${tasks.length - done} Belum selesai',
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Rentang waktu',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: ['Hari Ini', 'Minggu Ini', 'Bulan Ini']
              .map(
                (e) => Chip(
                  label: Text(e),
                  backgroundColor: e == 'Minggu Ini'
                      ? AppColors.butter
                      : Colors.white,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
