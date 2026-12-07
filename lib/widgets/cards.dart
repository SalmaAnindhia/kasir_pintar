import 'package:flutter/material.dart';
import '../tokens/design_tokens.dart';

/// Kartu umum: border radius, shadow, padding konsisten.
class AppCard extends StatelessWidget {
  final Widget child;
  final double? padding;
  final EdgeInsetsGeometry? margin;
  final bool showShadow;
  final Color? color;
  final BorderRadius? borderRadius;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.showShadow = true,
    this.color,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color ?? DesignTokens.surface,
      elevation: showShadow ? 2 : 0,
      margin: margin ?? EdgeInsets.all(DesignTokens.spaceMd),
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(DesignTokens.radiusMd),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(padding ?? DesignTokens.cardPadding),
        child: child,
      ),
    );
  }
}

/// Kartu produk untuk daftar di Home.
class ProductCard extends StatelessWidget {
  final String name;
  final String category;
  final double price;
  final int stock;
  final VoidCallback? onTap;
  final bool showStock;

  const ProductCard({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    this.onTap,
    this.showStock = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: DesignTokens.surface,
          borderRadius: BorderRadius.circular(DesignTokens.radiusMd),
          border: Border.all(color: DesignTokens.divider),
        ),
        child: Padding(
          padding: EdgeInsets.all(DesignTokens.spaceMd),
          child: Row(
            children: [
              // Placeholder "gambar" produk (kotak warna + huruf).
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: DesignTokens.primaryContainer,
                  borderRadius: BorderRadius.circular(DesignTokens.radiusSm),
                ),
                alignment: Alignment.center,
                child: Text(
                  name.isNotEmpty ? name[0].toUpperCase() : 'A',
                  style: DesignTokens.titleSmall.copyWith(
                    color: DesignTokens.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: DesignTokens.spaceSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: DesignTokens.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: DesignTokens.spaceXs),
                    Row(
                      children: [
                        Text(
                          category,
                          style: DesignTokens.bodySmall.copyWith(
                            color: DesignTokens.textAssistive,
                          ),
                        ),
                        if (showStock)
                          const SizedBox(width: DesignTokens.spaceSm),
                        if (showStock)
                          Container(
                            padding:
                                EdgeInsets.symmetric(
                                  horizontal: DesignTokens.spaceXs,
                                  vertical: DesignTokens.spaceXs * 0.5,
                                ),
                            decoration: BoxDecoration(
                              color: stock < 20
                                  ? DesignTokens.warningContainer
                                  : DesignTokens.successContainer,
                              borderRadius:
                                  BorderRadius.circular(DesignTokens.radiusSm),
                            ),
                            child: Text(
                              '$stock stok',
                              style: DesignTokens.bodySmall.copyWith(
                                color: stock < 20
                                    ? DesignTokens.warning
                                    : DesignTokens.success,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: DesignTokens.spaceSm),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: DesignTokens.textAssistive,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
