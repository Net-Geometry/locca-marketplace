import 'package:sixam_mart/features/auth/domain/reposotories/auth_repo_interface.dart';
import 'package:sixam_mart/features/verification/domein/reposotories/verification_repo_interface.dart';
import 'package:sixam_mart/features/verification/domein/services/verification_service_interface.dart';

class VerificationService implements VerificationServiceInterface {
  final VerificationRepoInterface verificationRepoInterface;
  final AuthRepoInterface authRepoInterface;

  VerificationService({required this.verificationRepoInterface, required this.authRepoInterface});

}