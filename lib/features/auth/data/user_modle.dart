class UserModle {
  final String name;
  final String email;
  final String? image;
  final String? address;
  final String? visa;
  final String? token;

  UserModle({
    required this.name,
    required this.email,
    this.image,
    this.address,
    this.visa,
    this.token,
  });

  factory UserModle.fromJson(Map<String, dynamic> json) {
    return UserModle(
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      image: json["image"],      // هترجع null لو السيرفر مرجعش
      address: json["address"],  // نفس الكلام
      visa: json["Visa"],        // خلي بالك الـ V كابيتال حسب الريسبونس
      token: json["token"],
    );
  }
}
