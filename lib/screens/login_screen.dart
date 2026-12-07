import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/router.dart' as app_routes;
import '../providers/auth_provider.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';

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

  // PENTING: setiap kolom harus punya FocusNode sendiri.
  // (Sebelumnya dua kolom memakai satu _focusNode, makanya ketikan
  // email masuk ke kolom password.)
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _loading = false;
  String? _errorMessage;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final auth = context.read<AuthProvider>();
      await auth.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      setState(() => _loading = false);
      // pushReplacement: tombol Back tidak kembali ke halaman login.
      Navigator.of(context, rootNavigator: true)
          .pushReplacementNamed(app_routes.Router.beranda);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _errorMessage = e.toString().replaceAll('Exception:', '').trim();
      });
    }
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return InputDecoration(
      hintText: hint,
      hintStyle:
          DesignTokens.bodyMedium.copyWith(color: DesignTokens.textAssistive),
      prefixIcon: Icon(icon, size: 20, color: DesignTokens.textSecondary),
      suffixIcon: suffix,
      filled: true,
      fillColor: DesignTokens.inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: border(Colors.transparent),
      enabledBorder: border(Colors.transparent),
      focusedBorder: border(DesignTokens.inputBorderFocused, 1.5),
      errorBorder: border(DesignTokens.error),
      focusedErrorBorder: border(DesignTokens.error, 1.5),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: DesignTokens.labelMedium),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignTokens.background,
      body: Stack(
        children: [
          ..._buildBackgroundBlobs(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildHeader(),
                  const SizedBox(height: DesignTokens.spaceLg),
                  _buildFormCard(),
                  const SizedBox(height: DesignTokens.spaceLg),
                  _buildSignupRow(),
                  const SizedBox(height: DesignTokens.spaceXl),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: DesignTokens.primary,
            borderRadius: BorderRadius.circular(DesignTokens.radiusXl),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.storefront_outlined,
            size: 40,
            color: DesignTokens.textWhite,
          ),
        ),
        const SizedBox(height: DesignTokens.spaceMd),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Kasir Pro',
              style: DesignTokens.headlineLarge.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.6,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: DesignTokens.badgeCoralBg,
                borderRadius: BorderRadius.circular(DesignTokens.radiusFull),
              ),
              child: Text(
                'POS',
                style: DesignTokens.labelSmall.copyWith(
                  color: DesignTokens.accentDark,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: DesignTokens.spaceLg),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 6,
          children: [
            Text('Selamat Datang Kembali!', style: DesignTokens.headlineLarge),
            Text('👋', style: DesignTokens.headlineLarge),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Masuk untuk mengelola kasir dan penjualan tokomu',
          textAlign: TextAlign.center,
          style: DesignTokens.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DesignTokens.cardPadding),
      decoration: BoxDecoration(
        color: DesignTokens.surface,
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _fieldLabel('Alamat Email'),
                TextFormField(
                  controller: _emailController,
                  focusNode: _emailFocus,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  onFieldSubmitted: (_) => _passwordFocus.requestFocus(),
                  style: DesignTokens.bodyLarge,
                  decoration: _fieldDecoration(
                    hint: 'nama@tokomu.com',
                    icon: Icons.mail_outline,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Email wajib diisi';
                    }
                    if (!v.contains('@')) return 'Masukkan email yang valid';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceMd),
                _fieldLabel('Kata Sandi'),
                TextFormField(
                  controller: _passwordController,
                  focusNode: _passwordFocus,
                  obscureText: _obscurePassword,
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  onFieldSubmitted: (_) => _loading ? null : _onSubmit(),
                  style: DesignTokens.bodyLarge,
                  decoration: _fieldDecoration(
                    hint: '••••••••',
                    icon: Icons.lock_outline,
                    suffix: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 20,
                        color: DesignTokens.textSecondary,
                      ),
                      onPressed: _togglePasswordVisibility,
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
                    if (v.length < 6) return 'Minimal 6 karakter';
                    return null;
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      app_routes.Router.forgotPassword,
                    ),
                    child: Text(
                      'Lupa Password?',
                      style: DesignTokens.labelMedium
                          .copyWith(color: DesignTokens.primary),
                    ),
                  ),
                ),
                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      _errorMessage!,
                      style: DesignTokens.bodySmall.copyWith(
                        color: DesignTokens.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                AppButton(
                  label: _loading ? 'Memproses...' : 'Masuk',
                  onPressed: _loading ? null : _onSubmit,
                  icon: Icons.arrow_forward_ios,
                  fullWidth: true,
                  radius: DesignTokens.radiusFull,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _buildQuickLogin(),
        ],
      ),
    );
  }

  Widget _buildQuickLogin() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: DesignTokens.surfaceVariant,
        borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: DesignTokens.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.fingerprint,
              size: 18,
              color: DesignTokens.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Masuk Cepat Kasir',
                  style: DesignTokens.labelMedium
                      .copyWith(color: DesignTokens.textPrimary),
                ),
                Text(
                  'Gunakan PIN atau Fingerprint',
                  style: DesignTokens.labelMedium.copyWith(
                    color: DesignTokens.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
            onTap: () {
              // TODO: sambungkan ke fitur PIN.
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Fitur PIN segera hadir')),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                'Buka PIN',
                style: DesignTokens.labelMedium
                    .copyWith(color: DesignTokens.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignupRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Belum punya akun?', style: DesignTokens.bodyMedium),
        const SizedBox(width: 4),
        AppTextButtonWidget(
          label: 'Buat Akun Baru',
          onPressed: () =>
              Navigator.pushNamed(context, app_routes.Router.signup),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.verified_user_outlined,
              size: 14,
              color: DesignTokens.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              'Koneksi kasir terenkripsi aman',
              style: DesignTokens.labelMedium.copyWith(
                color: DesignTokens.textSecondary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Versi 2.4.1 (Stable UMKM)',
          style: DesignTokens.labelSmall.copyWith(
            color: DesignTokens.textAssistive,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildBackgroundBlobs() {
    return [
      Positioned(
        top: -32,
        right: -24,
        child: Container(
          width: 160,
          height: 160,
          decoration: const BoxDecoration(
            color: DesignTokens.accentCoralSoft,
            shape: BoxShape.circle,
          ),
        ),
      ),
      Positioned(
        top: 80,
        left: -48,
        child: Container(
          width: 144,
          height: 144,
          decoration: const BoxDecoration(
            color: DesignTokens.accentYellowSoft,
            shape: BoxShape.circle,
          ),
        ),
      ),
    ];
  }
}