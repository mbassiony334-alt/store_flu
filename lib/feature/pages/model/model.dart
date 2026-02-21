import 'package:dio/dio.dart';
import 'package:project_store/feature/pages/model/data.dart';

class ProductApp {
  static Dio dio = Dio();

  static Future<List<Product>> getData() async {
    var response = await dio.get(
      "https://elwekala.onrender.com/product/Laptops",
    );
    List bodyJson = response.data["product"];
    List<Product> prodList = bodyJson.map((e) => Product.fromJson(e)).toList();
    print(prodList[0].image);
    print(prodList[0].id);
    print(prodList[0].price);
    return prodList;
  }

}
