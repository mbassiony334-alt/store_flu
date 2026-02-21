import 'package:dio/dio.dart';
import 'package:project_store/feature/Auth/model/Authdata.dart';
import 'package:project_store/feature/pages/model/data.dart';

class Cartproduct {
  static Dio dio = Dio();

  // static addFavourity(Product prod) async {
  static Future<void> addcart({
    required String productId,
    int quantity = 1,
  }) async {
    await dio.post(
      "https://elwekala.onrender.com/cart/add",
      data: {
        "nationalId": Authdata.currentUser!.nationalId ?? " 01notfound",
        "productId": productId,
        "quantity": quantity,
      },
     
    );

    // print(fav.statusMessage);
    // print(fav.statusCode);
    // print(fav.data);
  }

  static Future<List<Product>> getAllcart() async {
    var cart = await dio.get(
      "https://elwekala.onrender.com/cart/allProducts",
      data: {"nationalId": Authdata.currentUser!.nationalId ?? " 01notfound"},
    );
    List jsonBody = cart.data["products"];
    List<Product> list = jsonBody.map((e) => Product.fromJson(e)).toList();
    return list;
    // print(fav.statusMessage);
    // print(fav.statusCode);
    // print(fav.data);
  }


  static Future<void> delcart({required String productId}) async {
    await dio.delete(
      "https://elwekala.onrender.com/favorite",
      data: {"nationalId": Authdata.currentUser, "productId": productId},
    );
  }

}
