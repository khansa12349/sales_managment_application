class CustomerMaster {
  final int? id;
  final String name;
  final String address;
  final int areaId;
  final int categoryId;

  CustomerMaster({
    this.id,
    required this.name,
    required this.address,
    required this.areaId,
    required this.categoryId,
  });

  // Convert from JSON
  factory CustomerMaster.fromJson(Map<String, dynamic> json) {
    return CustomerMaster(
      id: json['id'],
      name: json['name'],
      address: json['address'],
      areaId: json['areaId'],
      categoryId: json['categoryId'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'address': address,
      'areaId': areaId,
      'categoryId': categoryId,
    };
  }
}
