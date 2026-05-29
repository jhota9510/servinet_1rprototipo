import '../models/user_model.dart';
import '../models/contractor_model.dart';
import 'user_services.dart';
import 'contractor_services.dart';

class AuthService {
  final UserService _userService = UserService();

  final ContractorServices _contractorService = ContractorServices();

  Future<dynamic> login(
    String username,
    String password,
  ) async {
    final users = await _userService.getUsers();

    try {
      final user = users.firstWhere(
        (user) => user.username == username && user.password == password,
      );

      return user;
    } catch (e) {}

    final contractors = await _contractorService.getContractors();

    try {
      final contractor = contractors.firstWhere(
        (contractor) =>
            contractor.username == username && contractor.password == password,
      );

      return contractor;
    } catch (e) {}

    return null;
  }
}
