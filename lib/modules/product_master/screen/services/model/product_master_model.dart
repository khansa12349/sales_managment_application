class ProductMaster {
  final String name;
  final int categoryId;
  final int brandId;
  final double pricingRate;
  final double salesRate;

  ProductMaster({
    required this.name,
    required this.categoryId,
    required this.brandId,
    required this.pricingRate,
    required this.salesRate,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'categoryId': categoryId,
      'brandId': brandId,
      'pricingRate': pricingRate,
      'salesRate': salesRate,
    };
  }
}
