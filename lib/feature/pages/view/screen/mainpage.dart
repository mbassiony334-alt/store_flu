import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/Auth/view/screen/logain.dart';
import 'package:project_store/feature/elctronicproduct/cubit/product_elct_cubit.dart';
import 'package:project_store/feature/pages/cubit/product_cubit.dart';
import 'package:project_store/feature/pages/view/screen/Labpage.dart';
import 'package:project_store/feature/pages/view/screen/elctronicPage.dart';
import 'package:project_store/feature/pages/view/screen/profile.dart';

class MainPge extends StatelessWidget {
  const MainPge({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductElctCubit()..getCubit()),
        BlocProvider(create: (context) => ProductCubit()..getDataCubit()),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: Text("welcome ${Authdata.currentUser!.name}"),
          leading: CircleAvatar(
            backgroundImage: NetworkImage(
              "${Authdata.currentUser!.profileImage}",
            ),
          ),
          actions: [
            PopupMenuButton(
              onSelected: (value) {
                if (value == "profile") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserProfileScreen(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => loginPage()),
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: "profile", child: Text("Profile")),
                PopupMenuItem(value: "login", child: Text("Login")),
              ],
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  "Electronics",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 150,
                child: BlocBuilder<ProductElctCubit, ProductElctState>(
                  builder: (context, state) {
                    if (state is ProductElctLoading) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (state is ProductElctSuccess) {
                      return InkWell(
                        onTap: () =>  Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Elctronicpage()),
                      ),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.prod.length,
                          itemBuilder: (context, index) {
                            return Container(
                              width: 120,
                              margin: EdgeInsets.all(8),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  state.prod[index].image,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8),
                child: Text(
                  "Labs Products",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              BlocBuilder<ProductCubit, ProductState>(
                builder: (context, state) {
                  if (state is ProductLoadding) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductSuccess) {
                    return InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Labpage()),
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: state.list.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: EdgeInsets.all(8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                state.list[index].image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
