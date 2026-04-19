import 'dart:convert';
import 'package:flutter_application_1/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static Future<List<Product>> fetchAllProduct() async {
    String url = "https://fakestoreapi.com/products";

    try {
      final responce = await http.get(Uri.parse(url));

      if (responce.statusCode == 200) {
        List<dynamic> responceData = json.decode(responce.body);
        List<Product> products = responceData.map((json) {
          return Product.fromJson(json);
        }).toList();
        return products;
      } else {
        print(
          "Faild to fetch the peoduct the status code : ${responce.statusCode}",
        );
        throw Exception("Faild to fetch product");
      }
    } catch (error) {
      print("Error : $error");
      throw Exception("Faild to fetch products");
    }
  }

  static Future<Product> fetchSingleProduct(int id) async {
    final String url = "https://fakestoreapi.com/products/$id";

    try {
      final responce = await http.get(Uri.parse(url));
      if (responce.statusCode == 200) {
        Product product = Product.fromJson(json.decode(responce.body));
        return product;
      } else {
        print("Failed to fetch product. Status code : ${responce.statusCode}");
        throw Exception("Failed to fetch product");
      }
    } catch (error) {
      print("Error : $error");
      throw Exception("Failed to fetch product");
    }
  }
}
