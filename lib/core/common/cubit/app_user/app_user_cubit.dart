import 'package:bloc/bloc.dart';
import 'package:blog_app/core/entities/user.dart';
import 'package:meta/meta.dart';

part 'app_user_state.dart';

class AppUserCubit extends Cubit<AppUserState> {
  AppUserCubit() : super(AppUserInitial());

  void updateUser(AppUser? user) {
    if (user == null) {
      emit(AppUserInitial());
    } else {
      emit(AppUserData(user: user));
    }
  }
}
