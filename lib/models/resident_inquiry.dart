class ResidentInquiry {
  ResidentInquiry({
    required this.name,
    required this.subject,
    required this.service,
    required this.message,
    required this.date,
    this.office = '',
    this.status = 'New',
    this.response,
  });

  final String name;
  final String subject;
  final String service;
  final String message;
  final String date;
  final String office;
  String status;
  String? response;
}
