class AppLinkUrl {
  static const String baseUrl = "http://127.0.0.1:8000/api/v1/";
  static const String login = "auth/login";
  static const String tellerDeposit = "teller/deposit";
  static const String tellerWithdraw = "teller/withdraw";
  static const String pendingApprovals = "teller/pending-approvals";
  static String tellerApprove(int id) =>
      'teller/transactions/$id/teller-approve';
}
