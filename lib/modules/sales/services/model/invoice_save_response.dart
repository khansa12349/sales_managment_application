class InvoiceSaveResponse {
  final String message;
  final int invoiceId;

  InvoiceSaveResponse({required this.message, required this.invoiceId});

  factory InvoiceSaveResponse.fromJson(Map<String, dynamic> json) {
    return InvoiceSaveResponse(
      message: json['message'],
      invoiceId: json['invoiceId'],
    );
  }
}
