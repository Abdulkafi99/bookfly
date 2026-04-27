import 'package:bookfly/src/core/shared_prefrence_repository.dart';
import 'package:bookfly/src/layout/cubit/BookFlyCubit.dart';
// ignore: unused_import

import 'package:bookfly/src/modules/profile/cubit.dart';

import 'package:bookfly/src/shared/components/components.dart';
import 'package:bookfly/src/shared/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ProfileCubit(),
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: BlocConsumer<BookFlyCubit, BookFlyState>(
                listener: (context, state) {},
                builder: (context, state) {
                  var usermodel = BookFlyCubit.get(context).model;

                  var profileImage = ProfileCubit.get(context).profileImage;

                  return SingleChildScrollView(
                      child: Container(
                          padding: EdgeInsets.all(0.1),
                          child: Column(children: [
                            Align(
                              heightFactor: 1,
                              alignment: AlignmentDirectional.bottomCenter,
                              child: Stack(
                                  alignment: AlignmentDirectional.topEnd,
                                  children: [
                                    SizedBox(
                                      height: 2,
                                    ),
                                    Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(7.0),
                                          topRight: Radius.circular(7.0),
                                        )),
                                        child: Card(
                                          elevation: 11.0,
                                          clipBehavior:
                                              Clip.antiAliasWithSaveLayer,
                                          child: Image(
                                            fit: BoxFit.cover,
                                            height: 200.0,
                                            width: double.infinity,
                                            image: (AssetImage(
                                                'assets/images/cover.jpg')),
                                          ),
                                        )),
                                    Align(
                                      heightFactor: 2.2,
                                      alignment:
                                          AlignmentDirectional.bottomCenter,
                                      child: Stack(
                                          alignment:
                                              AlignmentDirectional.bottomEnd,
                                          children: [
                                            Container(
                                              height: 120.0,
                                              width: 120.0,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.white),
                                              child: CircleAvatar(
                                                radius: 8.0,
                                                backgroundColor:
                                                    Colors.orangeAccent,
                                                child: CircleAvatar(
                                                  radius: 58.0,
                                                  backgroundImage: (profileImage !=
                                                          null)
                                                      ? FileImage(profileImage)
                                                          as ImageProvider
                                                      : AssetImage(
                                                          'assets/images/person1.jpg'),
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                                onPressed: () {
                                                  ProfileCubit.get(context)
                                                      .getProfileImage();
                                                },
                                                icon: CircleAvatar(
                                                    backgroundColor:
                                                        Colors.orangeAccent,
                                                    radius: 14.0,
                                                    child: Icon(
                                                      Icons.edit,
                                                      color: Colors.black,
                                                      size: 18,
                                                    )))
                                          ]),
                                    ),
                                  ]),
                            ),
                            SizedBox(
                              height: 7,
                            ),
                            Text(
                              '${usermodel.username}',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            TextButton(
                                onPressed: () {
                                  // navigateTo(context, edit_profile());
                                },
                                child: Text(
                                  'Edit Your Profile',
                                  style: TextStyle(
                                      color: primary1Color,
                                      fontWeight: FontWeight.bold),
                                )),
                            SizedBox(
                              height: 40,
                            ),
                            ListTile(
                                selectedTileColor: primary1Color,
                                autofocus: true,
                                onTap: () {
                                  //   navigateTo(context, MyShiftsScreen());
                                },
                                focusColor: primary1Color,
                                hoverColor: primary1Color,
                                title: Text(
                                  'My Hotel Reservations',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                leading: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Colors.grey.withOpacity(0.1),
                                  ),
                                  child: Icon(Icons.book_online),
                                ),
                                trailing: Icon(
                                  Icons.arrow_right_outlined,
                                  size: 40,
                                )),
                            SizedBox(
                              height: 0.4,
                            ),
                            ListTile(
                                onTap: () {},
                                focusColor: primary1Color,
                                hoverColor: primary1Color,
                                title: Text('My  notifications',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                                leading: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: Colors.grey.withOpacity(0.1),
                                  ),
                                  child: Icon(Icons.notification_add),
                                ),
                                trailing: Icon(
                                  Icons.arrow_right_outlined,
                                  size: 40,
                                )),
                            Card(
                                elevation: 1.0,
                                margin: const EdgeInsets.fromLTRB(
                                    25.0, 8.0, 25.0, 12.0),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14.0)),
                                child: Column(
                                  children: <Widget>[
                                    ListTile(
                                      leading: const Icon(
                                        Icons.logout,
                                        color: primary1Color,
                                      ),
                                      title: const Text(
                                        "LOG OUT",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      onTap: () {
                                        SharedPreferencesRepository().logout();
                                        // navigateAndFinish(
                                        //    context, const WelcomeScreen());
                                      },
                                    ),
                                  ],
                                )),
                          ])));
                })));
  }
}
