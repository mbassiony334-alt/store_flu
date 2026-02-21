import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/core/sidecard/sideCard.dart';
import 'package:project_store/feature/Cart/cubit/cartCubit.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit()..getallcart(),
      child: Scaffold(
        appBar: AppBar(centerTitle: true, title: Text("cart Item")),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is Cartloading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is CartSucces) {
              return ListView.builder(
                itemCount: state.list.length,
                itemBuilder: (context, ind) {
                  return SideCard(prod: state.list[ind], name: "car");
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
