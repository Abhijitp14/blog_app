import 'package:blog_app/core/error/exceptions.dart';
import 'package:blog_app/core/error/failure.dart';
import 'package:blog_app/features/auth/data/datasources/auth_remote_data_soucre.dart';

import 'package:blog_app/core/entities/user.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSoucre _authRemoteDataSoucre;

  AuthRepositoryImpl({required AuthRemoteDataSoucre authRemoteDataSoucre})
    : _authRemoteDataSoucre = authRemoteDataSoucre;
  @override
  Future<Either<Failure, AppUser>> loginUpWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await _authRemoteDataSoucre.loginUpWithEmailPassword(
        email: email,
        password: password,
      ),
    );
  }

  @override
  Future<Either<Failure, AppUser>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async => await _authRemoteDataSoucre.signUpWithEmailPassword(
        name: name,
        email: email,
        password: password,
      ),
    );
  }

  Future<Either<Failure, AppUser>> _getUser(
    Future<AppUser> Function() fn,
  ) async {
    try {
      final userId = await fn();
      print(userId);
      return right(userId);
    } on AuthException catch (e) {
      return left(Failure(e.message));
    } on ServerException catch (e) {
      print(e.message);
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, AppUser>> currentUser() async {
    try {
      final user = await _authRemoteDataSoucre.getCurrentUser();
      if (user == null) return left(Failure('User not logged in'));
      return right(user);
    } on ServerException catch (e) {
      print(e.message);
      return left(Failure(e.message));
    }
  }
}
