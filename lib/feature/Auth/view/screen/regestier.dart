import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:project_store/core/widget/customTextfeild.dart';
import 'package:project_store/core/widget/vaildator.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';

import 'package:project_store/feature/Auth/view/screen/logain.dart';

// ignore: camel_case_types
class RegsiterPage extends StatefulWidget {
  const RegsiterPage({super.key});

  @override
  State<RegsiterPage> createState() => _RegsiterPage();
}

class _RegsiterPage extends State<RegsiterPage> {
  TextEditingController emailcontroler = TextEditingController();
  TextEditingController passcontroler = TextEditingController();
  TextEditingController namecontroler = TextEditingController();
  TextEditingController phonecontroler = TextEditingController();
  TextEditingController nationalcontroler = TextEditingController();
  TextEditingController gendercontroler = TextEditingController();
  TextEditingController profilecontroler = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("regestier Page"), centerTitle: true),

      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextField(
              validator: (val) => MyValidators.displayNamevalidator(val),
              keyboardType: TextInputType.name,
              controller: namecontroler,
              label: "name",
              hint: "entre your name",
            ),
            CustomTextField(
              validator: (val) => MyValidators.emailValidator(val),
              keyboardType: TextInputType.emailAddress,
              controller: emailcontroler,
              label: "Email",
              hint: "entre your email",
            ),
            CustomTextField(
              validator: (v) => MyValidators.passwordValidator(v),
              keyboardType: TextInputType.text,
              obscureText: true,
              controller: passcontroler,
              label: "password",
              hint: "entre passsword",
            ),

            CustomTextField(
              validator: (v) => MyValidators.phoneValidator(v),

              controller: phonecontroler,
              keyboardType: TextInputType.phone,
              label: "phone",
              hint: "entre your phone",
            ),

            // CustomTextField(
            //   keyboardType: ,
            //   controller: profilecontroler,
            //   label: "profile",
            //   hint: "file upload",
            // ),
            CustomTextField(
              controller: gendercontroler,
              label: "gender",
              hint: "male / female",
            ),

            CustomTextField(
              validator: (v) => MyValidators.nationalIdValidator(v),

              keyboardType: TextInputType.number,
              controller: nationalcontroler,
              label: "national ID",
              hint: "entre nID",
            ),
            Gap(2),
            IconButton(
              onPressed: () {
                context.read<AutCubit>().addimage();
              },
              icon: Icon(Icons.camera_alt),
            ),

            BlocConsumer<AutCubit, AutState>(
              listener: (context, state) {
                if (state is AutregestState) {
                  if (state.regest["status"] == "error") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,
                        content: Text(state.regest["message"]),
                      ),
                    );
                  } else if (state.regest["status"] == "success") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        content: Text(state.regest["message"]),
                      ),
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => loginPage()),
                    );
                  }
                }
              },

              builder: (context, state) {
                AutCubit cubitData = BlocProvider.of<AutCubit>(context);
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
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
                      child: Icon(Icons.login_outlined),
                    ),
                    Gap(9),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => loginPage()),
                        );
                      },
                      child: Text("Sign"),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
