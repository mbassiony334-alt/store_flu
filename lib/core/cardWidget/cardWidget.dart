// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';
import 'package:project_store/feature/pages/model/data.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({super.key, required this.prod});

  final Product prod;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Product Image with "SALE" badge ───────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  children: [
                    SizedBox(
                      height: 180,
                      width: double.infinity,
                      child: Image.network(
                        prod.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey.shade300,
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 40,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    // Sale badge
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'SALE',
                          style: GoogleFonts.poppins(
                            color: AppColors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Gap(12),

              // ─── Product Title ──────────────────────────────────
              Text(
                prod.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.blackDeep,
                ),
              ),

              const Gap(8),

              // ─── Price + Actions ────────────────────────────────
              Row(
                children: [
                  Text(
                    '\$${prod.price}',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.orange,
                    ),
                  ),
                  const Spacer(),
                  // Favourite pill button
                  _ActionButton(
                    icon: Icons.favorite,
                    iconColor: Colors.red.shade600,
                    onTap: () => context.read<FavCubit>().addfavour(prod.id),
                  ),
                  const Gap(8),
                  // Cart pill button
                  _ActionButton(
                    icon: Icons.shopping_bag_outlined,
                    iconColor: AppColors.blackDeep,
                    onTap: () => context.read<CartCubit>().addCart(prod.id),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.black26, width: 1),
          color: Colors.white,
        ),
        child: Icon(icon, size: 18, color: iconColor),
      ),
    );
  }
}
