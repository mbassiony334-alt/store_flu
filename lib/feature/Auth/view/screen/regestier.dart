import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/core/widget/customTextfeild.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';
import 'package:project_store/feature/Auth/view/screen/logain.dart';

// ignore: camel_case_types
class RegsiterPage extends StatefulWidget {
  const RegsiterPage({super.key});

  @override
  State<RegsiterPage> createState() => _RegsiterPage();
}

class _RegsiterPage extends State<RegsiterPage> {
  final TextEditingController emailcontroler = TextEditingController();
  final TextEditingController passcontroler = TextEditingController();
  final TextEditingController namecontroler = TextEditingController();
  final TextEditingController phonecontroler = TextEditingController();
  final TextEditingController nationalcontroler = TextEditingController();
  final TextEditingController gendercontroler = TextEditingController();

  @override
  void dispose() {
    emailcontroler.dispose();
    passcontroler.dispose();
    namecontroler.dispose();
    phonecontroler.dispose();
    nationalcontroler.dispose();
    gendercontroler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REGISTER')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ─── Header ──────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create Account',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.white,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Join us and start shopping',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),

            CustomTextField(
              keyboardType: TextInputType.name,
              controller: namecontroler,
              label: 'Full Name',
              hint: 'Enter your name',
              prefixIcon: Icons.person_outline,
            ),
            CustomTextField(
              keyboardType: TextInputType.emailAddress,
              controller: emailcontroler,
              label: 'Email',
              hint: 'Enter your email',
              prefixIcon: Icons.email_outlined,
            ),
            CustomTextField(
              keyboardType: TextInputType.text,
              obscureText: true,
              controller: passcontroler,
              label: 'Password',
              hint: 'Enter password',
              prefixIcon: Icons.lock_outline,
            ),
            CustomTextField(
              controller: phonecontroler,
              keyboardType: TextInputType.phone,
              label: 'Phone',
              hint: 'Enter your phone',
              prefixIcon: Icons.phone_outlined,
            ),
            CustomTextField(
              controller: gendercontroler,
              label: 'Gender',
              hint: 'male / female',
              prefixIcon: Icons.wc_outlined,
            ),
            CustomTextField(
              keyboardType: TextInputType.number,
              controller: nationalcontroler,
              label: 'National ID',
              hint: 'Enter national ID',
              prefixIcon: Icons.badge_outlined,
            ),

            // ─── Profile image picker ─────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Row(
                children: [
                  Text(
                    'Profile Photo:',
                    style: GoogleFonts.poppins(
                      color: AppColors.grey,
                      fontSize: 13,
                    ),
                  ),
                  const Gap(12),
                  InkWell(
                    onTap: () => context.read<AutCubit>().addimage(),
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.orange, width: 1.5),
                      ),
                      child: const Icon(
                        Icons.camera_alt_outlined,
                        color: AppColors.orange,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Gap(24),

            // ─── Buttons ──────────────────────────────────────────
            BlocConsumer<AutCubit, AutState>(
              listener: (context, state) {
                if (state is AutregestState) {
                  if (state.regest['status'] == 'error') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.regest['message'])),
                    );
                  } else if (state.regest['status'] == 'success') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.regest['message'])),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const loginPage()),
                    );
                  }
                }
              },
              builder: (context, state) {
                final cubitData = BlocProvider.of<AutCubit>(context);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Primary register button — white bg, black text
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.blackDeep,
                          side: const BorderSide(
                            color: AppColors.blackDeep,
                            width: 1.5,
                          ),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          cubitData.registerCubit(
                            email: emailcontroler.text,
                            password: passcontroler.text,
                            name: namecontroler.text,
                            phone: phonecontroler.text,
                            nationalId: nationalcontroler.text,
                            gender: gendercontroler.text,
                          );
                        },
                        icon: const Icon(Icons.person_add_outlined),
                        label: Text(
                          'REGISTER',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w800),
                        ),
                      ),
                      const Gap(12),
                      // Go to login — outline style
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: const BorderSide(
                            color: AppColors.white,
                            width: 1.5,
                          ),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const loginPage(),
                            ),
                          );
                        },
                        child: Text(
                          'ALREADY HAVE AN ACCOUNT? SIGN IN',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Gap(32),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
