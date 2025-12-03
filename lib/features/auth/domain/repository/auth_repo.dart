/*
auth repository - outlines the possible auth operations for this app
 */

import 'package:disparu/features/auth/domain/entities/app_user.dart';

abstract class AuthRepo{
  Future<AppUser?> LoginWithEmailPassword(String email, String password);
  Future<AppUser?> registerWithEmailPassword(String email, String password,String name);

  Future<void> logout();
  Future<AppUser?> getCurrentUser();
  

}