import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth_repository.dart';
import '../providers/auth_provider.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../widgets/inputs.dart';

/// Halaman BUAT AKUN BARU.
class SignUpScreen extends StatefulWidget {
  static const String routeName = '/signup';

  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _focusNode = FocusNode();
  bool _loading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSubmit(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    _errorMessage = null;

    try {
      final auth = context.read<AuthProvider>();
      await auth.signUp(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );
      if (mounted) {
        setState(() => _loading = false);
        if (_errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(_errorMessage!)),
          );
        }
        // Kembali ke login.
        if (Navigator.of(context).canPop()) Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _errorMessage = e.toString().replaceAll('Exception:', '').trim();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DesignTokens.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Buat Akun Baru', style: DesignTokens.titleMedium),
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
                AppInput(
                  label: 'Nama Lengkap',
                  controller: _nameController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nama wajib diisi';
                    if (v.length < 3) return 'Nama minimal 3 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceMd),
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
                const SizedBox(height: DesignTokens.spaceMd),
                AppPasswordInput(
                  label: 'Kata Sandi',
                  controller: _passwordController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
                    if (v.length < 6) return 'Minimal 6 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceMd),
                AppPasswordInput(
                  label: 'Konfirmasi Kata Sandi',
                  controller: _confirmController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Konfirmasi wajib diisi';
                    if (v != _passwordController.text) {
                      return 'Kata sandi tidak cocok';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                AppButton(
                  label: _loading ? 'Memproses...' : 'Daftar',
                  onPressed: _loading ? null : () => _onSubmit(context),
                  icon: Icons.arrow_forward_ios,
                  fullWidth: true,
                  radius: DesignTokens.radiusLg,
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'Sudah punya akun? Masuk',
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
