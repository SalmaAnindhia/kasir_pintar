import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/router.dart' as app_routes;
import '../data/repositories/auth_repository.dart';
import '../providers/auth_provider.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../widgets/inputs.dart';

/// Halaman LUPA KATA SANDI.
class ForgotPasswordScreen extends StatefulWidget {
  static const String routeName = '/forgot-password';

  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      // DUMMY: langsung tampilkan pesan sukses palsu tanpa mengirim ke server.
      await Future.delayed(const Duration(milliseconds: 700));
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Link reset kata sandi telah dikirim'),
            duration: Duration(seconds: 3),
          ),
        );
        Navigator.of(context).pop();
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Lupa Kata Sandi', style: DesignTokens.titleMedium),
      ),
      body: Container(
        color: DesignTokens.background,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: DesignTokens.spaceMd,
            vertical: DesignTokens.spaceXl,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const Icon(
                  Icons.lock_reset_outlined,
                  size: 80,
                  color: DesignTokens.textAssistive,
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                Text(
                  'Lupa kata sandi?',
                  style: DesignTokens.headlineMedium,
                ),
                const SizedBox(height: DesignTokens.spaceSm),
                Text(
                  'Kirimkan email kamu, kita kirimkan panduan pemulihan.',
                  style: DesignTokens.bodyMedium.copyWith(
                    color: DesignTokens.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: DesignTokens.spaceXxl),
                AppInput(
                  label: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Email wajib diisi';
                    if (!v.contains('@')) return 'Masukkan email yang valid';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                AppButton(
                  label: _loading ? 'Mengirim...' : 'Kirim',
                  onPressed: _loading ? null : _onSubmit,
                  icon: Icons.mail_outline,
                  fullWidth: true,
                  radius: DesignTokens.radiusLg,
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'Kembali ke login',
                    style: DesignTokens.titleSmall.copyWith(
                      color: DesignTokens.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
