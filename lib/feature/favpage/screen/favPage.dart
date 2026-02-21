import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/core/sidecard/sideCard.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';

class FavPage extends StatelessWidget {
  const FavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavCubit()..getfavour(),
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text("Favourit Item")),
        body: BlocBuilder<FavCubit, FavState>(
          builder: (context, state) {
            if (state is Favloading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is FavGetFav) {
              return ListView.builder(
                itemCount: state.list.length,
                itemBuilder: (context, ind) {
                  return SideCard(prod: state.list[ind]);
                },
              );
            }

            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
