import 'package:dio/dio.dart';
import 'package:project_store/feature/Auth/model/userModel.dart';

class Authdata {
  static final Dio dio = Dio();
  static User? currentUser;
  static loginData(String email, String password) async {
    try {
      var repo = await dio.post(
        "https://elwekala.onrender.com/user/login",
        data: {"email": email, "password": password},
      );
      var response = repo.data;
      print("${response["status"]}");
      print("${response["message"]}");
      print(response);
     currentUser= User.fromJson(response["user"]);
      return response;
    } on DioException catch (e) {
      print(e.message);
      print(e.error);
    }
  }

  static Future<dynamic> regestData({
    required email,
    required password,
    required name,
    required phone,
    required nationalId,
    required gender,
    required profileIm
    // required this.profileImage,
  }) async {
    try {
      var repo = await dio.post(
        "https://elwekala.onrender.com/user/register",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
          "nationalId": nationalId,
          "gender": gender,
          "profileImage":profileIm
        },
      );
      var response = repo.data;
      print("${response["status"]}");
      print("${response["message"]}");
      print(response);
      return response;
    } on DioException catch (e) {
      print(e.message);
      print(e.error);
    }
  }
}
