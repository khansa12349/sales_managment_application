class CustomerArea {
  final int? id;
  final String? name;

  CustomerArea({this.id, this.name});

  factory CustomerArea.fromJson(Map<String, dynamic> json) {
    return CustomerArea(
      id: json['id'],
      name: json['name'],
    );
  }

  @override
  String toString() => name ?? '';
}
