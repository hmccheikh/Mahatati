class Station {
  final String id;
  final String name;
  final String phone;
  final List<String> bankAccounts;
  bool isActivated; // المدير فقط من يغيرها
  DateTime trialEndDate;

  Station({
    required this.id,
    required this.name,
    required this.phone,
    required this.bankAccounts,
    this.isActivated = false,
    required this.trialEndDate,
  });
}

class Admin {
  String username = "cheikh";
  String password = "1234";
  double monthlyFee = 2000.0; // أوقية جديدة
}
