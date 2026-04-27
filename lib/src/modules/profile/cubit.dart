import 'dart:io';

import 'package:bookfly/src/modules/profile/state.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  File? profileImage;
  var picker = ImagePicker();

  Future<void> getProfileImage() async {
    final PickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (PickedFile != null) {
      profileImage = File(PickedFile.path);
    } else {
      print('no image selected');
    }
    ;
  }

  // File? image1;
  // Future pickimage(ImageSource source) async {
  //   try {
  //     final image = await ImagePicker().pickImage(source: source);
  //     if (image1 == null) return print('no image selected');
  //     final imagepar = await saveImagePermanently(image1!.path);
  //     // final imageTemprory = File(image1!.path);
  //     image1 = imagepar;
  //   } on PlatformException catch (e) {
  //     print('faild to pick image :$e');
  //   }
  // }

  // Future<File> saveImagePermanently(String imagepath) async {
  //   final dic = await getApplicationDocumentsDirectory();

  //   final name = basename(imagepath);

  //   final imag = File('  ${directory.path}/$name');
  //   return File(imagepath).copy(imagepath);
}
