import os

path = "D:\\kasir pintar\\lib\\screens\\login_screen.dart"

content = """import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/router.dart' as app_routes;
import '../providers/auth_provider.dart';
import '../tokens/design_tokens.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = '/login';
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _focusNode = FocusNode();
  bool _loading = false;
  String? _errorMessage;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() { _obscurePassword = !_obscurePassword; });
  }

  void _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _errorMessage = null; });
    try {
      final auth = context.read<AuthProvider>();
      await auth.signIn(email: _emailController.text.trim(), password: _passwordController.text);
      if (mounted) {
        setState(() => _loading = false);
        Navigator.of(context, rootNavigator: true).pushNamed(app_routes.Router.beranda);
      }
    } catch (e) {
      if (mounted) {
        setState(() { _loading = false; _errorMessage = e.toString().replaceAll('Exception:', '').trim(); });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      body: Stack(
        children: [
          Container(color: DesignTokens.splashBg),
          ..._buildBackgroundBlobs(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 72, height: 72,
                      decoration: BoxDecoration(color: DesignTokens.primary, borderRadius: BorderRadius.circular(DesignTokens.radiusXl)),
                      alignment: Alignment.center,
                      child: const Icon(Icons.storefront_outlined, size: 40, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: DesignTokens.spaceLg),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Kasir Pro', textAlign: TextAlign.center, style: DesignTokens.headingLarge.copyWith(fontFamily: DesignTokens.fontFamilyBaloo2, letterSpacing: -0.6)),
                      const SizedBox(width: 8),
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: ShapeDecoration(color: DesignTokens.primaryLight, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusFull))),
                        child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text('POS', textAlign: TextAlign.center, style: DesignTokens.labelSmall.copyWith(fontFamily: DesignTokens.fontFamilyNunito, letterSpacing: 0.5)),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: DesignTokens.spaceSm),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Selamat Datang Kembali!', style: DesignTokens.headlineLarge.copyWith(fontFamily: DesignTokens.fontFamilyBaloo2, letterSpacing: -0.24)),
                      const SizedBox(width: 8),
                      Icon(Icons.sentiment_satisfied_alt, size: 24, color: DesignTokens.textSecondary),
                    ],
                  ),
                  const SizedBox(height: DesignTokens.spaceXs),
                  Text('Masuk untuk mengelola kasir dan penjualan tokomu', style: DesignTokens.bodyMedium.copyWith(color: DesignTokens.textSecondary), textAlign: TextAlign.center),
                  const SizedBox(height: DesignTokens.spaceXxl),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          focusNode: _focusNode,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          obscuringCharacter: '\u2022',
                          decoration: InputDecoration(
                            labelText: 'Alamat Email',
                            labelStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.inputLabel),
                            hintText: 'nama@tokomu.com',
                            hintStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
                            filled: true, fillColor: DesignTokens.inputFill,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorder)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorder)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorderFocused, width: 2)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                          ),
                          validator: (v) { if (v == null || v.isEmpty) return 'Email wajib diisi'; if (!v.contains('@')) return 'Masukkan email yang valid'; return null; },
                        ),
                        const SizedBox(height: DesignTokens.spaceMd),
                        TextFormField(
                          controller: _passwordController,
                          focusNode: _focusNode,
                          obscureText: _obscurePassword,
                          keyboardType: TextInputType.visiblePassword,
                          textInputAction: TextInputAction.done,
                          decoration: InputDecoration(
                            labelText: 'Kata Sandi',
                            labelStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.inputLabel),
                            hintText: '••••••••',
                            hintStyle: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
                            filled: true, fillColor: DesignTokens.inputFill,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorder)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorder)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), borderSide: BorderSide(color: DesignTokens.inputBorderFocused, width: 2)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                            suffixIcon: IconButton(icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, size: 18, color: DesignTokens.textAssistive), onPressed: _togglePasswordVisibility, padding: EdgeInsets.zero, constraints: const BoxConstraints()),
                          ),
                          validator: (v) { if (v == null || v.isEmpty) return 'Kata sandi wajib diisi'; if (v.length < 6) return 'Minimal 6 karakter'; return null; },
                        ),
                        const SizedBox(height: DesignTokens.spaceLg),
                        AppButton(label: _loading ? 'Memproses...' : 'Masuk', onPressed: _loading ? null : _onSubmit, icon: Icons.arrow_forward_ios, fullWidth: true, radius: DesignTokens.radiusLg),
                        const SizedBox(height: DesignTokens.spaceLg),
                        if (_errorMessage != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(_errorMessage!, style: DesignTokens.bodySmall.copyWith(color: DesignTokens.error, fontWeight: FontWeight.w600), textAlign: TextAlign.center)),
                        const SizedBox(height: DesignTokens.spaceLg),
                        TextButton(onPressed: () => Navigator.pushNamed(context, app_routes.Router.forgotPassword), child: Text('Lupa kata sandi?', style: DesignTokens.titleSmall.copyWith(color: DesignTokens.primary, fontWeight: FontWeight.w600))),
                        const SizedBox(height: DesignTokens.spaceLg),
                        Row(children: [
                          Expanded(child: Divider(color: DesignTokens.divider)),
                          Padding(padding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceSm), child: Text('atau', style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive))),
                          Expanded(child: Divider(color: DesignTokens.divider)),
                        ]),
                        const SizedBox(height: DesignTokens.spaceLg),
                        AppTextButtonWidget(label: 'Buat Akun Baru', onPressed: () => Navigator.pushNamed(context, app_routes.Router.signup)),
                        const SizedBox(height: DesignTokens.spaceLg),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(bottom: DesignTokens.spaceMd, left: 0, right: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: ShapeDecoration(color: DesignTokens.surfaceVariant, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), side: BorderSide(color: DesignTokens.divider))),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.fingerprint, size: 16, color: DesignTokens.primary),
              const SizedBox(width: DesignTokens.spaceXs),
              Text('Masuk Cepat Kasir', style: DesignTokens.bodySmall.copyWith(fontFamily: DesignTokens.fontFamilyNunito, fontWeight: FontWeight.w700)),
              const SizedBox(width: DesignTokens.spaceSm),
              Text('Gunakan PIN atau Fingerprint', style: DesignTokens.bodySmall.copyWith(fontFamily: DesignTokens.fontFamilyNunito, fontWeight: FontWeight.w400)),
              const Spacer(),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: ShapeDecoration(color: DesignTokens.primaryLight, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusFull))),
                child: Text('Buka PIN', style: DesignTokens.labelSmall.copyWith(fontFamily: DesignTokens.fontFamilyNunito, color: DesignTokens.primary, fontWeight: FontWeight.w700)),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBackgroundBlobs() {
    return [
      Positioned(top: -32, right: -24, child: Container(width: 140, height: 140, decoration: BoxDecoration(color: DesignTokens.brandPrimary.withValues(alpha: 0.15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusFull)))),
      Positioned(bottom: -40, left: -20, child: Container(width: 160, height: 160, decoration: BoxDecoration(color: DesignTokens.primaryLight.withValues(alpha: 0.10), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusFull)))),
    ];
  }
}
"""

with open(path, 'w') as f:
    f.write(content)
print('FILE WRITTEN SUCCESSFULLY')
