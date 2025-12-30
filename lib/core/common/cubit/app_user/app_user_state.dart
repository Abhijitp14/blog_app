part of 'app_user_cubit.dart';

@immutable
sealed class AppUserState {}

final class AppUserInitial extends AppUserState {}

final class AppUserData extends AppUserState {
  final AppUser user;

  AppUserData({required this.user});
}
