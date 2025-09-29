class SalesReportModel {
  final int invoiceId;
  final String invoiceNumber;
  final DateTime date;
  final String customerName;
  final double totalAmount; // store as double

  SalesReportModel({
    required this.invoiceId,
    required this.invoiceNumber,
    required this.date,
    required this.customerName,
    required this.totalAmount,
  });

  factory SalesReportModel.fromJson(Map<String, dynamic> json) {
    return SalesReportModel(
      invoiceId: json['invoiceId'],
      invoiceNumber: json['invoiceNumber'],
      date: DateTime.parse(json['date']),
      customerName: json['customerName'],
      totalAmount: double.tryParse(json['totalAmount'].toString()) ?? 0.0,
    );
  }
}
