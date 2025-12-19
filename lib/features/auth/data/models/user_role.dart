enum UserRole { customer, teller, manager, admin }

extension UserRoleX on UserRole {
  static UserRole fromApi(String value) {
    switch (value.toLowerCase()) {
      case 'customer':
        return UserRole.customer;
      case 'teller':
        return UserRole.teller;
      case 'manager':
        return UserRole.manager;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.customer;
    }
  }

  String get apiValue => name;
}
