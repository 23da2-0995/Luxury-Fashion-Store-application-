import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedImageIndex = 0;
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    // Get product from route arguments or use default
    final product =
        ModalRoute.of(context)?.settings.arguments as Product? ??
        Product(
          id: '1',
          name: 'Cashmere Sculptural Coat',
          price: 97500,
          description:
              'A meticulously crafted cashmere coat featuring sculptural lines and a relaxed silhouette. Made from the finest Italian cashmere.',
          category: 'Outerwear',
          size: 'M',
          images: [
            'https://images.unsplash.com/photo-1539533113208-f6df8cc8b543?w=800',
            'https://images.unsplash.com/photo-1548624313-0396c75e4b1a?w=800',
          ],
          colors: ['Bone White', 'Charcoal', 'Camel'],
          sizes: ['XS', 'S', 'M', 'L', 'XL'],
          isNew: true,
          badge: 'LIMITED',
        );

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    'PRODUCT DETAILS',
                    style: theme.textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image carousel
                    SizedBox(
                      height: 400,
                      child: PageView.builder(
                        itemCount: product.images.length,
                        onPageChanged: (index) {
                          setState(() => _selectedImageIndex = index);
                        },
                        itemBuilder: (context, index) {
                          return CachedNetworkImage(
                            imageUrl: product.images[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            placeholder: (context, url) => Container(
                              color: AppColors.backgroundMedium,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: AppColors.backgroundMedium,
                              child: const Icon(
                                Icons.image_not_supported,
                                size: 48,
                                color: AppColors.textMuted,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // Image indicators
                    if (product.images.length > 1)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            product.images.length,
                            (index) => Container(
                              width: _selectedImageIndex == index ? 24 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              decoration: BoxDecoration(
                                color: _selectedImageIndex == index
                                    ? AppColors.primaryDark
                                    : AppColors.textMuted.withValues(
                                        alpha: 0.3,
                                      ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ),

                    // Product info
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Badge
                          if (product.badge != null)
                            Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accentCream,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                product.badge!,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),

                          // Name and price
                          Text(
                            product.name,
                            style: theme.textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            cartProvider.formatLKR(product.price),
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product.category,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Description
                          Text(
                            product.description,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.6,
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Colors
                          if (product.colors.isNotEmpty) ...[
                            Text(
                              'COLOR',
                              style: theme.textTheme.labelSmall?.copyWith(
                                letterSpacing: 1.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              children: List.generate(
                                product.colors.length,
                                (index) => GestureDetector(
                                  onTap: () => setState(
                                    () => _selectedColorIndex = index,
                                  ),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _selectedColorIndex == index
                                          ? AppColors.primaryDark
                                          : AppColors.cardWhite,
                                      borderRadius: BorderRadius.circular(25),
                                      border: _selectedColorIndex != index
                                          ? Border.all(color: AppColors.border)
                                          : null,
                                    ),
                                    child: Text(
                                      product.colors[index],
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: _selectedColorIndex == index
                                                ? Colors.white
                                                : AppColors.textPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],

                          // Sizes
                          if (product.sizes.isNotEmpty &&
                              product.sizes.first != 'One Size') ...[
                            Text(
                              'SIZE',
                              style: theme.textTheme.labelSmall?.copyWith(
                                letterSpacing: 1.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              children: List.generate(
                                product.sizes.length,
                                (index) => GestureDetector(
                                  onTap: () => setState(
                                    () => _selectedSizeIndex = index,
                                  ),
                                  child: Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: _selectedSizeIndex == index
                                          ? AppColors.primaryDark
                                          : AppColors.cardWhite,
                                      borderRadius: BorderRadius.circular(12),
                                      border: _selectedSizeIndex != index
                                          ? Border.all(color: AppColors.border)
                                          : null,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      product.sizes[index],
                                      style: theme.textTheme.labelMedium
                                          ?.copyWith(
                                            color: _selectedSizeIndex == index
                                                ? Colors.white
                                                : AppColors.textPrimary,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],

                          // Details section
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundMedium.withValues(
                                alpha: 0.5,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                _DetailRow(
                                  icon: Icons.local_shipping_outlined,
                                  text:
                                      'Free shipping on orders over Rs. 15,000',
                                ),
                                const SizedBox(height: 12),
                                _DetailRow(
                                  icon: Icons.refresh,
                                  text: '30-day return policy',
                                ),
                                const SizedBox(height: 12),
                                _DetailRow(
                                  icon: Icons.verified_outlined,
                                  text: 'Authenticity guaranteed',
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom action bar
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'TOTAL PRICE',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.textSecondary,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            cartProvider.formatLKR(product.price),
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          cartProvider.addToCart(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product.name} added to cart!'),
                              backgroundColor: AppColors.primaryDark,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              duration: const Duration(milliseconds: 1200),
                            ),
                          );
                          Navigator.pushNamed(context, '/cart');
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_bag_outlined, size: 18),
                            SizedBox(width: 8),
                            Text('ADD TO CART'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primaryDark),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
