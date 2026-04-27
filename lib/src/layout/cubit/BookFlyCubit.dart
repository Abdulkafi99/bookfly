import 'package:bookfly/src/modules/profile/profile-screen.dart';
import 'package:bookfly/src/modules/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/shared_prefrence_repository.dart';
import '../../models/user.dart';
import '../../modules/home/home_screen.dart';

part 'BookFlyStates.dart';

class BookFlyCubit extends Cubit<BookFlyState> {
  BookFlyCubit() : super(LayoutInitial());

  static BookFlyCubit get(context) => BlocProvider.of(context);

  int selectedScreenIndex = 0;
  final screens = [
    const HomeScreen(),
    //const MapScreen(),
    const ProfilePage(),
    const SettingScreen(),
  ];
  User model = SharedPreferencesRepository().getUserInfo();

  void changeScreen(int index) {
    selectedScreenIndex = index;
    emit(LayoutChangeNotifier());
  }
}
