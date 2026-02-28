import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _usernameCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  bool _isLoading = false;
  String? _error;
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _usernameCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() { _isLoading = true; _error = null; });
    final gs = context.read<GameState>();
    final success = await gs.login(_usernameCtrl.text.trim(), _pinCtrl.text.trim());
    if (mounted) {
      setState(() { _isLoading = false; });
      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() { _error = 'Invalid username or PIN'; });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppTheme.bgDark, Color(0xFF141830)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnim,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: AppTheme.glowShadow(AppTheme.primaryPurple),
                      ),
                      child: const Icon(Icons.psychology, size: 56, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    Text('Neural Quest', style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      foreground: Paint()..shader = const LinearGradient(
                        colors: [AppTheme.primaryCyan, AppTheme.primaryPurple],
                      ).createShader(const Rect.fromLTWH(0, 0, 250, 50)),
                    )),
                    const SizedBox(height: 8),
                    Text('Master AI Engineering', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.textMuted)),
                    const SizedBox(height: 48),
                    // Form
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: AppTheme.glassmorphism(borderRadius: 20, opacity: 0.08),
                      child: Column(children: [
                        TextField(
                          controller: _usernameCtrl,
                          decoration: const InputDecoration(
                            hintText: 'Username',
                            prefixIcon: Icon(Icons.person_outline, color: AppTheme.primaryCyan),
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _pinCtrl,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: const InputDecoration(
                            hintText: 'PIN (4-6 digits)',
                            prefixIcon: Icon(Icons.lock_outline, color: AppTheme.primaryCyan),
                            counterText: '',
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 12),
                          Text(_error!, style: const TextStyle(color: AppTheme.error, fontSize: 13)),
                        ],
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: AppTheme.glowShadow(AppTheme.primaryPurple),
                            ),
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                              ),
                              child: _isLoading
                                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                  : const Text('Login', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 24),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: RichText(text: const TextSpan(children: [
                        TextSpan(text: "Don't have an account? ", style: TextStyle(color: AppTheme.textMuted)),
                        TextSpan(text: 'Sign Up', style: TextStyle(color: AppTheme.primaryCyan, fontWeight: FontWeight.w600)),
                      ])),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
