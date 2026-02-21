import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/core/bloc/bloc.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';

import 'package:project_store/feature/Auth/view/screen/regestier.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';
// import 'package:project_store/feature/pages/model/model.dart';

void main() {
  Bloc.observer = MyBlocObserver();
  // ProductApp().addFavourity();
  runApp(MyApp());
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
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: RegsiterPage(),
        // Homapage()),
      ),
    );
  }
}
