import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';

import 'package:project_store/feature/Auth/model/Authdata.dart';

part 'aut_state.dart';

class AutCubit extends Cubit<AutState> {
  AutCubit() : super(AutInitial());

  loginCubit(String email, String password) async {
    emit(AutLoading());
    var repo = await Authdata.loginData(email, password);
    emit(AutLogainState(login: repo));
  }

  final ImagePicker picker = ImagePicker();
  File? image;
  String? profileimg;
  addimage() async {
    final pickedim = await picker.pickImage(source: ImageSource.camera);
    image = File(pickedim!.path);
    Uint8List bytes = image!.readAsBytesSync();
    profileimg = base64Encode(bytes);
    emit(UpdateIMg());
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
      profileIm: profileimg,
    );
    emit(AutregestState(regest: repo));
  }
}
