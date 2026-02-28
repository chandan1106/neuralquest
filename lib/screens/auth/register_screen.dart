import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  final _usernameCtrl = TextEditingController();
  final _displayCtrl = TextEditingController();
  final _pinCtrl = TextEditingController();
  final _confirmPinCtrl = TextEditingController();
  bool _isLoading = false;
  String? _error;
  late AnimationController _animCtrl;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _usernameCtrl.dispose();
    _displayCtrl.dispose();
    _pinCtrl.dispose();
    _confirmPinCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final username = _usernameCtrl.text.trim();
    final display = _displayCtrl.text.trim();
    final pin = _pinCtrl.text.trim();
    if (username.isEmpty || display.isEmpty || pin.isEmpty) {
      setState(() => _error = 'All fields are required');
      return;
    }
    if (pin.length < 4) {
      setState(() => _error = 'PIN must be at least 4 digits');
      return;
    }
    if (pin != _confirmPinCtrl.text.trim()) {
      setState(() => _error = 'PINs do not match');
      return;
    }
    setState(() { _isLoading = true; _error = null; });
    final gs = context.read<GameState>();
    final success = await gs.register(username, display, pin);
    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        setState(() => _error = 'Username already taken');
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
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: AppTheme.glowShadow(AppTheme.primaryCyan),
                      ),
                      child: const Icon(Icons.rocket_launch, size: 44, color: Colors.white),
                    ),
                    const SizedBox(height: 20),
                    Text('Create Account', style: Theme.of(context).textTheme.displayMedium),
                    const SizedBox(height: 8),
                    Text('Start your AI journey', style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.textMuted)),
                    const SizedBox(height: 36),
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: AppTheme.glassmorphism(borderRadius: 20, opacity: 0.08),
                      child: Column(children: [
                        TextField(controller: _displayCtrl, style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(hintText: 'Display Name', prefixIcon: Icon(Icons.badge_outlined, color: AppTheme.primaryCyan))),
                        const SizedBox(height: 14),
                        TextField(controller: _usernameCtrl, style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(hintText: 'Username', prefixIcon: Icon(Icons.person_outline, color: AppTheme.primaryCyan))),
                        const SizedBox(height: 14),
                        TextField(controller: _pinCtrl, obscureText: true, keyboardType: TextInputType.number, maxLength: 6,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(hintText: 'PIN (4-6 digits)', prefixIcon: Icon(Icons.lock_outline, color: AppTheme.primaryCyan), counterText: '')),
                        const SizedBox(height: 14),
                        TextField(controller: _confirmPinCtrl, obscureText: true, keyboardType: TextInputType.number, maxLength: 6,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(hintText: 'Confirm PIN', prefixIcon: Icon(Icons.lock, color: AppTheme.primaryCyan), counterText: '')),
                        if (_error != null) ...[
                          const SizedBox(height: 12),
                          Text(_error!, style: const TextStyle(color: AppTheme.error, fontSize: 13)),
                        ],
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity, height: 54,
                          child: Container(
                            decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(16), boxShadow: AppTheme.glowShadow(AppTheme.primaryCyan)),
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _register,
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                              child: _isLoading
                                  ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                  : const Text('Create Account', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: RichText(text: const TextSpan(children: [
                        TextSpan(text: 'Already have an account? ', style: TextStyle(color: AppTheme.textMuted)),
                        TextSpan(text: 'Login', style: TextStyle(color: AppTheme.primaryCyan, fontWeight: FontWeight.w600)),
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
