import 'package:dio/dio.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/pages/model/data.dart';

class Fovproduct {
  static Dio dio = Dio();

  // static addFavourity(Product prod) async {
  static Future<void> addFavourity({required String productId}) async {
    await dio.post(
      "https://elwekala.onrender.com/favorite",
      data: {"nationalId": Authdata.currentUser!.nationalId??" 01notfound", "productId": productId},
    );
    

    // print(fav.statusMessage);
    // print(fav.statusCode);
    // print(fav.data);
  }

  static Future<List<Product>> getFavourity() async {
    var fav = await dio.get(
      "https://elwekala.onrender.com/favorite",
      data: {"nationalId": Authdata.currentUser!.nationalId??" 01notfound"},
    );
    List jsonBody = fav.data["favoriteProducts"];
    List<Product> list = jsonBody.map((e) => Product.fromJson(e)).toList();
    return list;
    // print(fav.statusMessage);
    // print(fav.statusCode);
    // print(fav.data);
  }

  static Future<void> delFavourity({required String productId}) async {
    await dio.delete(
      "https://elwekala.onrender.com/favorite",
      data: {"nationalId": Authdata.currentUser!.nationalId??" 01notfound", "productId": productId},
    );
  }
}
