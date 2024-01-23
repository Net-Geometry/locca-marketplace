import 'package:sixam_mart/features/auth/domain/reposotories/auth_repo_interface.dart';
import 'package:sixam_mart/features/auth/domain/services/auth_service_interface.dart';

class AuthService implements AuthServiceInterface{
  final AuthRepoInterface authRepoInterface;
  AuthService({required this.authRepoInterface});

}