import 'package:material_ui/material_ui.dart';

import '../../core/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    final name = email.split('@').first;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
      children: [
        const Text(
          'Profil',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 46,
                backgroundColor: AppColors.butter,
                child: Icon(
                  Icons.person_rounded,
                  size: 52,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(email, style: const TextStyle(color: AppColors.muted)),
              const SizedBox(height: 8),
              const Chip(
                label: Text('Pejuang Deadline'),
                backgroundColor: AppColors.butter,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Card(
          elevation: 0,
          color: Colors.white,
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.flag_outlined, color: AppColors.amber),
                title: Text('Target belajar harian'),
                trailing: Text(
                  '2 jam',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.school_outlined, color: AppColors.amber),
                title: Text('Motivasi'),
                subtitle: Text('Sedikit progres tetap berarti.'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Profil siap diedit.'))),
          icon: const Icon(Icons.edit_outlined),
          label: const Text('Edit profil'),
        ),
      ],
    );
  }
}
