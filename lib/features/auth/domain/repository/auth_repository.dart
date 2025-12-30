import 'package:blog_app/core/error/failure.dart';

import 'package:blog_app/core/entities/user.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, AppUser>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });
  Future<Either<Failure, AppUser>> loginUpWithEmailPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, AppUser>> currentUser();
}
