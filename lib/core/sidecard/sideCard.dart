import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';
import 'package:project_store/feature/pages/model/data.dart';

class SideCard extends StatelessWidget {
  const SideCard({super.key, required this.prod, this.name});
  final Product prod;
  final String? name;

  @override
  Widget build(BuildContext context) {
    final bool isCart = name == 'car';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF2E2E2E), width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // Product thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  prod.image,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 52,
                    height: 52,
                    color: const Color(0xFF2E2E2E),
                    child: const Icon(
                      Icons.image_not_supported,
                      color: AppColors.grey,
                      size: 22,
                    ),
                  ),
                ),
              ),
              const Gap(14),
              // Product name
              Expanded(
                child: Text(
                  prod.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: AppColors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // Remove button
              InkWell(
                onTap: () {
                  isCart
                      ? context.read<CartCubit>().delCART(id: prod.id)
                      : context.read<FavCubit>().delFavour(id: prod.id);
                },
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.orange.withValues(alpha: 0.12),
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    size: 20,
                    color: AppColors.orange,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
