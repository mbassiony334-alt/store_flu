import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_store/core/widget/customTextfeild.dart';
import 'package:project_store/feature/Auth/cubit/aut_cubit.dart';
import 'package:project_store/feature/pages/view/screen/Labpage.dart';
import 'package:project_store/feature/pages/view/screen/mainpage.dart';

class loginPage extends StatefulWidget {
  const loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  TextEditingController emailcontroler = TextEditingController();
  TextEditingController passcontroler = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page"), centerTitle: true),

      body: Column(
        children: [
          CustomTextField(
            controller: emailcontroler,
            label: "Email",
            hint: "entre your email",
          ),
          CustomTextField(
            controller: passcontroler,
            label: "password",
            hint: "entre passsword",
          ),
          BlocConsumer<AutCubit, AutState>(
            listener: (context, state) {
              if (state is AutLogainState) {
                if (state.login["status"] == "error") {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(state.login["message"]),
                    ),
                  );
                } else if (state.login["status"] == "success") {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text(state.login["message"]),
                    ),
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => MainPge()),
                  );
                }
              }
            },

            builder: (context, state) {
              AutCubit cubitData = BlocProvider.of<AutCubit>(context);
              return ElevatedButton(
                onPressed: () {
                  cubitData.loginCubit(emailcontroler.text, passcontroler.text);
                },
                child: Text("Login"),
              );
            },
          ),
        ],
      ),
    );
  }
}
