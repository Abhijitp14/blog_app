import 'package:blog_app/core/error/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';
import 'package:blog_app/core/entities/user.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

class CurrentUser implements UseCase<AppUser, NoParams> {
  final AuthRepository _authRepository;

  CurrentUser({required AuthRepository authRepository})
    : _authRepository = authRepository;
  @override
  Future<Either<Failure, AppUser>> call(NoParams params) async {
    return await _authRepository.currentUser();
  }
}
