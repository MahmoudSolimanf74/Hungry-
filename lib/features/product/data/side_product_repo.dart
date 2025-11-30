import 'package:hungry/core/network/api_service.dart';
import 'package:hungry/features/product/data/side_product_model.dart';

class SideProductRepo {
  ApiService apiService = ApiService();

  //get topings
  Future<List<SideProductModel>> getTopping() async {
    try {
      final response = await apiService.get("/toppings");
      return (response["data"] as List)
          .map(((e) => SideProductModel.fromJson(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  //get side options
  Future<List<SideProductModel>> getSideSptions() async {
    try {
      final response = await apiService.get("/side-options");
      return (response["data"] as List)
          .map(((e) => SideProductModel.fromJson(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }
}
