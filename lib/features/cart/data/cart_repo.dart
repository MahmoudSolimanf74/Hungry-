import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_service.dart';
import 'package:hungry/features/cart/data/cart_model.dart';

class CartRepo {
  ApiService apiService = ApiService();

  //
  Future<void> addToCart(CartRequestModel cartData) async {
    // ignore: unused_local_variable
    final response = await apiService.post("/cart/add", cartData.tojson());
  }

  //
  // ignore: body_might_complete_normally_nullable
  Future<GetCartResponse?> getCartData() async {
    try {
      final response = await apiService.get("/cart");
      return GetCartResponse.fromjson(response);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //
}
