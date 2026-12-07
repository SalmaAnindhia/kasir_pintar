import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';
import '../widgets/buttons.dart';
import '../widgets/inputs.dart';

/// Halaman TAMBAH BARANG BARU.
class AddItemScreen extends StatefulWidget {
  static const String routeName = '/add-item';

  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController(text: '0');
  final _stockController = TextEditingController(text: '0');
  final _categoryController = TextEditingController(text: 'Makanan');
  final _focusNode = FocusNode();
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    _categoryController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final price = double.tryParse(_priceController.text) ?? 0;
    final stock = int.tryParse(_stockController.text) ?? 0;
    if (price <= 0 || stock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harga harus > 0 dan stok >= 0')),
      );
      return;
    }
    setState(() => _loading = true);

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _loading = false);
        _showSuccess();
      }
    });
  }

  void _showSuccess() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$_nameController.text berhasil ditambahkan'),
        action: SnackBarAction(label: 'OK', onPressed: () {}),
      ),
    );
    Navigator.of(context).pop();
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
        title: Text('Tambah Barang Baru', style: DesignTokens.titleMedium),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _loading ? null : _onSubmit,
          ),
        ],
      ),
      body: Container(
        color: DesignTokens.background,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: DesignTokens.spaceMd),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildPhotoSection(),
                const SizedBox(height: DesignTokens.spaceLg),
                AppInput(
                  label: 'Nama Barang',
                  controller: _nameController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Nama wajib diisi';
                    if (v.length < 3) return 'Minimal 3 karakter';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceMd),
                Row(
                  children: [
                    Expanded(
                      child: AppInput(
                        label: 'Harga (Rp)',
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Harga wajib diisi';
                          if (double.tryParse(v) == null || double.parse(v) <= 0) {
                            return 'Harga harus angka > 0';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: DesignTokens.spaceMd),
                    Expanded(
                      child: AppInput(
                        label: 'Stok',
                        controller: _stockController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Stok wajib diisi';
                          if (int.tryParse(v) == null || int.parse(v) < 0) {
                            return 'Stok harus angka >= 0';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DesignTokens.spaceMd),
                AppInput(
                  label: 'Kategori',
                  controller: _categoryController,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Kategori wajib diisi';
                    return null;
                  },
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                AppButton(
                  label: _loading ? 'Menyimpan...' : 'Simpan',
                  onPressed: _loading ? null : _onSubmit,
                  icon: Icons.check_circle_outline,
                  fullWidth: true,
                  radius: DesignTokens.radiusLg,
                ),
                const SizedBox(height: DesignTokens.spaceLg),
                Text(
                  'Atau',
                  style: DesignTokens.bodySmall.copyWith(
                    color: DesignTokens.textAssistive,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: DesignTokens.spaceSm),
                AppTextButtonWidget(
                  label: 'Gambar & Upload Foto (Demo)',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Foto belum diimplementasikan di demo')),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoSection() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 140,
          decoration: BoxDecoration(
            color: DesignTokens.surfaceVariant,
            borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
            border: Border.all(color: DesignTokens.divider),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.camera_alt_outlined, size: 40, color: DesignTokens.textAssistive),
              const SizedBox(height: DesignTokens.spaceSm),
              Text(
                'Foto produk (opsional)',
                style: DesignTokens.bodySmall.copyWith(color: DesignTokens.textAssistive),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
