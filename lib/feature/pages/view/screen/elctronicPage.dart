import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, BlocProvider;
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/cardWidget/elctronic.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/Auth/view/screen/logain.dart';
import 'package:project_store/feature/Cart/screen/cartpage.dart';
import 'package:project_store/feature/elctronicproduct/cubit/product_elct_cubit.dart';
import 'package:project_store/feature/favpage/screen/favPage.dart';
import 'package:project_store/feature/pages/view/screen/profile.dart';

class Elctronicpage extends StatelessWidget {
  const Elctronicpage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductElctCubit()..getCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'ELECTRONICS — ${Authdata.currentUser!.name}',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          leading: Padding(
            padding: const EdgeInsets.all(10.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                '${Authdata.currentUser!.profileImage}',
              ),
            ),
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, color: AppColors.white),
              onSelected: (value) {
                value == 'profile'
                    ? Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const UserProfileScreen(),
                        ),
                      )
                    : Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const loginPage(),
                        ),
                      );
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'profile', child: Text('Profile')),
                const PopupMenuItem(value: 'login', child: Text('Login')),
              ],
            ),
          ],
        ),

        body: BlocBuilder<ProductElctCubit, ProductElctState>(
          builder: (context, state) {
            if (state is ProductElctLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ProductElctSuccess) {
              return ListView.builder(
                itemCount: state.prod.length,
                itemBuilder: (context, ind) {
                  return ElctronicWidget(prod: state.prod[ind]);
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),

        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: const BoxDecoration(
            color: AppColors.blackDeep,
            border: Border(
              top: BorderSide(color: Color(0xFF2E2E2E), width: 1),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.orange,
                    side: const BorderSide(color: AppColors.orange, width: 1.5),
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FavPage()),
                    );
                  },
                  icon: const Icon(Icons.favorite_border),
                  label: Text(
                    'Favourites',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.white,
                    side: const BorderSide(color: AppColors.white, width: 1.5),
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CartPage()),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag_outlined),
                  label: Text(
                    'Cart',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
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
