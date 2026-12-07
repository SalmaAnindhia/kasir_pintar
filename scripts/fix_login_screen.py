#!/usr/bin/env python3
path = "D:\\kasir pintar\\lib\\screens\\login_screen.dart"

with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Fix the structure around Positioned widget
old_code = """          Positioned(bottom: DesignTokens.spaceMd, left: 0, right: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: ShapeDecoration(color: DesignTokens.surfaceVariant, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), side: BorderSide(color: DesignTokens.divider))),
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
            ),
          ),
        ],
      ),
    );
  }"""

new_code = """          Positioned(bottom: DesignTokens.spaceMd, left: 0, right: 0, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), decoration: ShapeDecoration(color: DesignTokens.surfaceVariant, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignTokens.radiusMd), side: BorderSide(color: DesignTokens.divider))),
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
  }"""

if old_code in content:
    content = content.replace(old_code, new_code)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print("FIXED")
else:
    print("OLD CODE NOT FOUND")
    print("Looking for 'Positioned(bottom: DesignTokens.spaceMd'...")
    if 'Positioned(bottom: DesignTokens.spaceMd' in content:
        print("Found Positioned")
    else:
        print("Positioned not found")
