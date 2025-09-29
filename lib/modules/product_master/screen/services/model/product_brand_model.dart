class ProductBrand {
  final int? id;
  final String? name;

  ProductBrand({this.id, this.name});

  factory ProductBrand.fromJson(Map<String, dynamic> json) {
    return ProductBrand(
      id: json['id'],
      name: json['name'],
    );
  }
}
