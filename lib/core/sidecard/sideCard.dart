import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';
import 'package:project_store/feature/favpage/cubit/fav_cubit.dart';
import 'package:project_store/feature/pages/model/data.dart';

class SideCard extends StatelessWidget {
  const SideCard({super.key, required this.prod, this.name});
  final Product prod;
  final String? name;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(prod.image),
                radius: 15,
              ),
              Gap(20),
              Expanded(
                child: Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  prod.name,
                  style: TextStyle(color: Colors.greenAccent, fontSize: 20),
                ),
              ),
              Spacer(),
              IconButton(
                onPressed: () {
                  (name == "car")
                      ? context.read<CartCubit>().delCART(id: prod.id)
                      : context.read<FavCubit>().delFavour(id: prod.id);
                },
                icon: Icon(
                  Icons.playlist_remove,
                  size: 25,
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
