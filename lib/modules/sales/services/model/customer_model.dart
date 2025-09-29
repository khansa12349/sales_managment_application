class CustomerModel {
  final int id;
  final String name;
  final String address;

  CustomerModel({
    required this.id,
    required this.name,
    required this.address,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      name: json['name'],
      address: json['address'],
    );
  }
}
