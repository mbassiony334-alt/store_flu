import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/core/widget/customTextfeild.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';
import 'package:project_store/feature/pages/view/screen/mainpage.dart';

class loginPage extends StatefulWidget {
  const loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  final TextEditingController emailcontroler = TextEditingController();
  final TextEditingController passcontroler = TextEditingController();

  @override
  void dispose() {
    emailcontroler.dispose();
    passcontroler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('LOGIN')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ─── Header ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back',
                    style: GoogleFonts.poppins(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.white,
                    ),
                  ),
                  const Gap(4),
                  Text(
                    'Sign in to continue shopping',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),

            CustomTextField(
              controller: emailcontroler,
              label: 'Email',
              hint: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icons.email_outlined,
            ),
            CustomTextField(
              controller: passcontroler,
              label: 'Password',
              hint: 'Enter password',
              obscureText: true,
              prefixIcon: Icons.lock_outline,
            ),

            const Gap(32),

            BlocConsumer<AutCubit, AutState>(
              listener: (context, state) {
                if (state is AutLogainState) {
                  if (state.login['status'] == 'error') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.login['message'])),
                    );
                  } else if (state.login['status'] == 'success') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.login['message'])),
                    );
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MainPge()),
                    );
                  }
                }
              },
              builder: (context, state) {
                final cubitData = BlocProvider.of<AutCubit>(context);
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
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
                      cubitData.loginCubit(
                        emailcontroler.text,
                        passcontroler.text,
                      );
                    },
                    child: Text(
                      'SIGN IN',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w800),
                    ),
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
