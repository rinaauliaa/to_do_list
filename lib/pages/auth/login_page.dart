import 'package:material_ui/material_ui.dart';

const _ink = Color(0xFF171717);
const _yellow = Color(0xFFFFC400);
const _softYellow = Color(0xFFFFE9A3);
const _paper = Color(0xFFFFFCF4);

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.registeredUsers,
    required this.onLogin,
    required this.onRegister,
    required this.loginPageBuilder,
    required this.registerPageBuilder,
    required this.dashboardBuilder,
  });
  final Map<String, String> registeredUsers;
  final bool Function(String email, String password) onLogin;
  final void Function(String email, String password) onRegister;
  final WidgetBuilder loginPageBuilder;
  final WidgetBuilder registerPageBuilder;
  final Widget Function(String email, void Function(BuildContext) onLogout)
  dashboardBuilder;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    setState(() => _error = null);
    if (!_formKey.currentState!.validate()) return;
    final email = _email.text.trim();
    if (!widget.onLogin(email, _password.text)) {
      setState(
        () => _error =
            'Email atau password salah. Coba lagi atau buat akun baru.',
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => widget.dashboardBuilder(email, _backToLogin),
      ),
    );
  }

  void _backToLogin(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: widget.loginPageBuilder),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Selamat datang',
      subtitle: 'Selesaikan satu hal kecil hari ini.',
      icon: Icons.check_rounded,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const FieldLabel('Email'),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'nama@email.com',
                prefixIcon: Icon(Icons.alternate_email_rounded),
              ),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Email wajib diisi' : null,
            ),
            const SizedBox(height: 18),
            const FieldLabel('Password'),
            TextFormField(
              controller: _password,
              obscureText: _hidePassword,
              decoration: InputDecoration(
                hintText: 'Masukkan password',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _hidePassword = !_hidePassword),
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (v) =>
                  v == null || v.isEmpty ? 'Password wajib diisi' : null,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ],
            const SizedBox(height: 24),
            PrimaryButton(label: 'Masuk', onPressed: _login),
            const SizedBox(height: 18),
            const SocialAuthOptions(action: 'Masuk'),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Belum punya akun?',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: widget.registerPageBuilder),
                  ),
                  child: const Text('Daftar sekarang'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
  });
  final String title, subtitle;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      body: SafeArea(
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              right: -170,
              bottom: -170,
              child: Container(
                width: 340,
                height: 340,
                decoration: const BoxDecoration(
                  color: _softYellow,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    children: [
                      _HeroPanel(title: title, subtitle: subtitle, icon: icon),
                      Transform.translate(
                        offset: const Offset(0, -30),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 500),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              width: double.infinity,
                              constraints: const BoxConstraints(minHeight: 420),
                              padding: const EdgeInsets.fromLTRB(
                                24,
                                28,
                                24,
                                18,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(52),
                                  topRight: Radius.circular(24),
                                  bottomRight: Radius.circular(64),
                                  bottomLeft: Radius.circular(24),
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x22000000),
                                    blurRadius: 24,
                                    offset: Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: child,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SocialAuthOptions extends StatelessWidget {
  const SocialAuthOptions({super.key, required this.action});
  final String action;

  @override
  Widget build(BuildContext context) {
    final providers = [
      (name: 'Google', icon: Icons.g_mobiledata_rounded),
      (name: 'Facebook', icon: Icons.facebook_rounded),
      (name: 'Apple', icon: Icons.phone_iphone_rounded),
    ];

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey.shade300)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'atau $action dengan',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ),
            Expanded(child: Divider(color: Colors.grey.shade300)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (var i = 0; i < providers.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 64,
                  child: OutlinedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$action dengan ${providers[i].name} belum tersedia.',
                          ),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _ink,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(providers[i].icon, size: 22),
                        Text(
                          providers[i].name,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
  final String title, subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 360,
      width: double.infinity,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(child: Container(color: _paper)),
          Positioned(
            top: 0,
            right: -85,
            child: Container(
              width: 170,
              height: 170,
              decoration: const BoxDecoration(
                color: _softYellow,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: 30,
            left: -85,
            child: Container(
              width: 170,
              height: 170,
              decoration: const BoxDecoration(
                color: _yellow,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 26, 28, 70),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const DoDayLogo(),
                  const Spacer(),
                  Text(
                    title,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark({required this.icon, required this.size});
  final IconData icon;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: _ink,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Icon(icon, color: _yellow, size: size * .62),
  );
}

class DoDayLogo extends StatelessWidget {
  const DoDayLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: _ink, width: 3),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.menu_book_rounded, color: _ink, size: 32),
              Positioned(
                right: 7,
                top: 8,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(
                    color: _yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: _ink, size: 13),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'DoDay',
          style: TextStyle(
            color: _ink,
            fontSize: 30,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
          ),
        ),
      ],
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(color: _ink, fontWeight: FontWeight.w700),
    ),
  );
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 56,
    child: FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: _ink,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
