class Product {
  final int id;
  final String name;
  final int categoryId;
  final int brandId;
  final double pricingRate;
  final double salesRate;

  Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.brandId,
    required this.pricingRate,
    required this.salesRate,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      categoryId: json['categoryId'],
      brandId: json['brandId'],
      pricingRate: double.tryParse(json['pricingRate'].toString()) ?? 0.0,
      salesRate: double.tryParse(json['salesRate'].toString()) ?? 0.0,
    );
  }
}
