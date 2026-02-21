import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder, BlocProvider;
import 'package:project_store/core/cardWidget/cardWidget.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/Auth/view/screen/logain.dart';
import 'package:project_store/feature/Cart/screen/cartpage.dart';
import 'package:project_store/feature/favpage/screen/favPage.dart';
import 'package:project_store/feature/pages/cubit/product_cubit.dart';
import 'package:project_store/feature/pages/view/screen/profile.dart';

class Homapage extends StatelessWidget {
  const Homapage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit()..getDataCubit(),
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

        body: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoadding) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is ProductSuccess) {
              return ListView.builder(
                itemCount: state.list.length,
                itemBuilder: (context, ind) {
                  return CardWidget(prod: state.list[ind]);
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
