class CartModel {
  final int productId;
  final int quantity;
  final double spicy;
  final List<int> toppings;
  final List<int> sideOptions;

  CartModel({
    required this.productId,
    required this.quantity,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });

  Map<String, dynamic> toJson() => {
    "product_id": productId,
    "quantity": quantity,
    "spicy": spicy,
    "toppings": toppings,
    "side_options": sideOptions,
  };
}

class CartRequestModel {
  List<CartModel>? cartItems;
  CartRequestModel({required this.cartItems});
  Map<String, dynamic> tojson() => {
    "items": cartItems?.map((e) => e.toJson()).toList(),
  };
}

class GetCartResponse {
  final int code;
  final String massage;
  final CartData cartData;

  GetCartResponse({
    required this.code,
    required this.massage,
    required this.cartData,
  });

  factory GetCartResponse.fromjson(Map<String, dynamic> json) {
    return GetCartResponse(
      code: json["code"],
      massage: json["massage"],
      cartData: CartData.fromJson(json["data"]),
    );
  }
}

class CartData {
  final int id;
  final String totalPrice;
  final List<CartItem> items;

  CartData({required this.id, required this.totalPrice, required this.items});

  factory CartData.fromJson(Map<String, dynamic> json) {
    return CartData(
      id: json["id"],
      totalPrice: json["totalPrice"],
      items: (json["items"] as List).map((e) => CartItem.fromjson(e)).toList(),
    );
  }
}

class CartItem {
  final int id;
  final int productId;
  final String name;
  final String image;
  final int quantity;
  final String price;
  final String spicy;

  CartItem({
    required this.id,
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.spicy,
  });

  factory CartItem.fromjson(Map<String, dynamic> json) {
    return CartItem(
      id: json["item_id"],
      productId: json["produc_id"],
      name: json["name"],
      image: json["image"],
      quantity: json["quantity"],
      price: json["price"],
      spicy: json["spicy"],
    );
  }
}
