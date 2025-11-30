class SideProductModel {
  final int id;
  final String name;
  final String image;

  SideProductModel({required this.id, required this.name, required this.image});

  factory SideProductModel.fromJson(Map<String, dynamic> json) {
    return SideProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
