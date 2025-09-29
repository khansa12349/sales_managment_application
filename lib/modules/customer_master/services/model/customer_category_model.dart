class CustomerCategory {
  final int? id;
  final String? name;

  CustomerCategory({this.id, this.name});

  factory CustomerCategory.fromJson(Map<String, dynamic> json) {
    return CustomerCategory(
      id: json['id'],
      name: json['name'],
    );
  }

  @override
  String toString() => name ?? '';
}
