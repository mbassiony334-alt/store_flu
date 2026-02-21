import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';


part 'aut_state.dart';

class AutCubit extends Cubit<AutState> {
  AutCubit() : super(AutInitial());

  loginCubit(String email, String password) async {
    emit(AutLoading());
    var repo = await Authdata.loginData(email, password);
    emit(AutLogainState(login: repo));
  }

  registerCubit({
    required email,
    required password,
    required name,
    required phone,
    required nationalId,
    required gender,
    // required this.profileImage,
  }) async {
    emit(AutLoading());
    var repo = await Authdata.regestData(
      email: email,
      password: password,
      name: name,
      phone: phone,
      nationalId: nationalId,
      gender: gender,
    );
    emit(AutregestState(regest: repo));
  }
}
