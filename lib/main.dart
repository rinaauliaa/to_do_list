import 'package:material_ui/material_ui.dart';

import 'core/app_theme.dart';
import 'pages/auth/landing_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/dashboard/dashboard_page.dart';

void main() => runApp(const StudyMateApp());

class MyApp extends StudyMateApp {
  const MyApp({super.key});
}

class StudyMateApp extends StatefulWidget {
  const StudyMateApp({super.key});
  @override
  State<StudyMateApp> createState() => _StudyMateAppState();
}

class _StudyMateAppState extends State<StudyMateApp> {
  final Map<String, String> users = {};
  bool login(String email, String password) =>
      users[email.toLowerCase()] == password;
  void register(String email, String password) =>
      setState(() => users[email.toLowerCase()] = password);
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'StudyMate',
    theme: AppTheme.light,
    home: LandingPage(loginPageBuilder: (_) => _loginPage()),
  );
  Widget _loginPage() => LoginPage(
    registeredUsers: users,
    onLogin: login,
    onRegister: register,
    loginPageBuilder: (_) => _loginPage(),
    registerPageBuilder: (_) =>
        RegisterPage(registeredUsers: users, onRegister: register),
    dashboardBuilder: (email, logout) =>
        DashboardPage(email: email, onLogout: logout),
  );
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({
    super.key,
    required this.registeredUsers,
    required this.onRegister,
  });
  final Map<String, String> registeredUsers;
  final void Function(String, String) onRegister;
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final form = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool hide = true;
  @override
  void dispose() {
    email.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  void submit() {
    if (!form.currentState!.validate()) return;
    final value = email.text.trim().toLowerCase();
    if (widget.registeredUsers.containsKey(value)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email sudah terdaftar.')));
      return;
    }
    widget.onRegister(value, password.text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => AuthShell(
    title: 'Buat akun baru',
    subtitle: 'Mulai atur belajar dengan lebih ringan.',
    icon: Icons.person_add_alt_1_rounded,
    child: Form(
      key: form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FieldLabel('Email'),
          TextFormField(
            controller: email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              hintText: 'nama@email.com',
              prefixIcon: Icon(Icons.email_outlined),
            ),
            validator: (v) =>
                v == null || !v.contains('@') ? 'Email tidak valid' : null,
          ),
          const SizedBox(height: 16),
          const FieldLabel('Password'),
          TextFormField(
            controller: password,
            obscureText: hide,
            decoration: InputDecoration(
              hintText: 'Minimal 6 karakter',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () => setState(() => hide = !hide),
                icon: Icon(
                  hide
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (v) =>
                v == null || v.length < 6 ? 'Minimal 6 karakter' : null,
          ),
          const SizedBox(height: 16),
          const FieldLabel('Konfirmasi password'),
          TextFormField(
            controller: confirm,
            obscureText: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.lock_reset_outlined),
            ),
            validator: (v) => v != password.text ? 'Password belum sama' : null,
          ),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Daftar', onPressed: submit),
          const SizedBox(height: 18),
          const SocialAuthOptions(action: 'Daftar'),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Sudah punya akun belumm? Masuk dulu lahhc'),
          ),
        ],
      ),
    ),
  );
}
