class InvoiceModel {
  final String invoiceNumber;
  final String date;

  InvoiceModel({required this.invoiceNumber, required this.date});

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      invoiceNumber: json['invoiceNumber'] ?? '',
      date: json['date'] ?? '',
    );
  }
}
