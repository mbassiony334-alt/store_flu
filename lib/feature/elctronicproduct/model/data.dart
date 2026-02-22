import 'package:dio/dio.dart';
import 'package:project_store/feature/elctronicproduct/model/model.dart';

class Elctronic {
  static Dio dio = Dio();

  static Future<List<ProductElctronic>> getData() async {
    var req = await dio.get(
      "https://fakestoreapi.com/products/category/electronics",
    );
    List repo = req.data;
    List<ProductElctronic> list = repo
        .map((e) => ProductElctronic.fromJson(e))
        .toList();
    return list;
  }
}
