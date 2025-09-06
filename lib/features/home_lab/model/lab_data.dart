import 'package:dio/dio.dart';

import 'lab_model.dart';

class LabData {
  final Dio dio = Dio();
  getData() async {
    var response =
    await dio.get("https://elwekala.onrender.com/product/Laptops");
    List data = response.data['product'];
    List<LapModel> list = data.map((e) => LapModel.fromJson(e)).toList();
    return list;
  }
}
