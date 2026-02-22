import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, BlocProvider;

import 'package:project_store/core/cardWidget/elctronic.dart';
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
          title: Text("welcome  ${Authdata.currentUser!.name}"),
          leading: CircleAvatar(
            backgroundImage: NetworkImage(
              "${Authdata.currentUser!.profileImage}",
            ),
          ),

          actions: [
            PopupMenuButton(
              onSelected: (value) {
                value == "profile"
                    ? Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserProfileScreen(),
                        ),
                      )
                    : Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => loginPage()),
                      );
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: "profile", child: Text("Profile")),
                PopupMenuItem(value: "logain", child: Text("logain")),
                // PopupMenuItem(value: "profile",child: Text("Profile"),)
              ],
            ),
          ],
        ),

        body: BlocBuilder<ProductElctCubit, ProductElctState>(
          builder: (context, state) {
            if (state is ProductElctLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is ProductElctSuccess) {
              return ListView.builder(
                itemCount: state.prod.length,
                itemBuilder: (context, ind) {
                  return ElctronicWidget(prod: state.prod[ind]);
                },
              );
            }
            return SizedBox.shrink();
          },
        ),

        bottomNavigationBar: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
          ),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FavPage()),
                    );
                  },
                  child: Row(
                    children: [Text("Favourite"), Icon(Icons.favorite)],
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartPage()),
                    );
                  },
                  child: Icon(Icons.shopping_cart),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
