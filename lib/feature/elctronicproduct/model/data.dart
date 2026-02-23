import 'package:dio/dio.dart';
import 'package:project_store/feature/elctronicproduct/model/model.dart';

class ElctronicData {
  static Dio dio = Dio();

  static Future<List<Elctronic>> getData() async {
    var req = await dio.get(
      "https://dummyjson.com/products/category/smartphones",
    );
    List repo = req.data["products"];
    List<Elctronic> list = repo
        .map((e) => Elctronic.fromJson(e))
        .toList();
    return list;
  }
}
