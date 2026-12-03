import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';
import '../../models/task.dart';
import '../home/home_page.dart';
import '../planner/planner_page.dart';
import '../stats/stats_page.dart';
import '../profile/profile_page.dart';
import '../../widgets/add_task_sheet.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.email, required this.onLogout});
  final String email;
  final void Function(BuildContext) onLogout;
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int tab = 0;
  DateTime selected = DateTime.now();
  final tasks = <StudyTask>[
    StudyTask(
      title: 'Selesaikan UI aplikasi',
      subject: 'Pemrograman Mobile',
      time: '10:00',
      date: DateTime.now(),
    ),
    StudyTask(
      title: 'Baca materi basis data',
      subject: 'Database',
      time: '13:30',
      date: DateTime.now(),
    ),
    StudyTask(
      title: 'Kumpulkan laporan PKL',
      subject: 'Laporan',
      time: '16:00',
      date: DateTime.now(),
      done: true,
    ),
  ];
  void addTask() async {
    final task = await showModalBottomSheet<StudyTask>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      builder: (_) => AddTaskSheet(date: selected),
    );
    if (task != null) setState(() => tasks.add(task));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        name: widget.email.split('@').first,
        tasks: tasks,
        selected: selected,
        onDate: (d) => setState(() => selected = d),
        onToggle: (t) => setState(() => t.done = !t.done),
        onDelete: (t) => setState(() => tasks.remove(t)),
        onEdit: (_) => addTask(),
        onNotifications: _notifications,
      ),
      PlannerPage(tasks: tasks),
      StatsPage(tasks: tasks),
      ProfilePage(email: widget.email),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Overview',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Logout',
            onPressed: () => widget.onLogout(context),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(index: tab, children: pages),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        backgroundColor: AppColors.butter,
        foregroundColor: AppColors.text,
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        backgroundColor: Colors.white,
        indicatorColor: AppColors.butter.withValues(alpha: .4),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Planner',
          ),
          NavigationDestination(
            icon: Icon(Icons.pie_chart_outline),
            selectedIcon: Icon(Icons.pie_chart_rounded),
            label: 'Statistik',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  void _notifications() => showModalBottomSheet(
    context: context,
    builder: (_) => const Padding(
      padding: EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Notifikasi',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.alarm_rounded, color: AppColors.amber),
            title: Text('Deadline laporan hari ini'),
            subtitle: Text('16:00 · Jangan lupa dikumpulkan!'),
          ),
        ],
      ),
    ),
  );
}
