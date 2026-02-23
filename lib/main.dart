import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/core/bloc/bloc.dart';
import 'package:project_store/core/theme/app_theme.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';

import 'package:project_store/feature/splash/splash.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/elctronicproduct/cubit/product_elct_cubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => FavCubit()),
        BlocProvider(create: (context) => AutCubit()),
        BlocProvider(create: (context) => CartCubit()),
        BlocProvider(create: (context) => ProductElctCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const SplashWidget(),
      ),
    );
  }
}
