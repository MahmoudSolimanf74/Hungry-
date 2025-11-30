import 'package:hungry/core/network/api_service.dart';
import 'package:hungry/features/home/data/product_modle.dart';

class ProductRepo {
  ApiService apiService = ApiService();
  //get product
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await apiService.get("/products");
      return (response["data"] as List)
          .map(((e) => ProductModel.fromJson(e)))
          .toList();
    } catch (e) {
      print(e);
      return [];
    }
  }
  //search

  //category
}
