import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService{
  // Get all categories
  static Future getCategories() async{
    var res = await http.get (
      Uri.parse("https://fakestoreapi.com/products/categories")
    );

    if(res.statusCode == 200){
      return jsonDecode(res.body);
    }
  }
//get products from category
  static Future getProducts(String category) async{
    var res = await http.get (
      Uri.parse("https://fakestoreapi.com/products/category/$category")
    );

    if(res.statusCode == 200){
      return jsonDecode(res.body);
    }
  }
}