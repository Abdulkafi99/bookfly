import 'package:bookfly/src/core/locator.dart';

import 'package:bookfly/src/modules/login/cubit/login_cubit.dart';

import 'package:bookfly/src/modules/splash/splash_screen.dart';
import 'package:bookfly/src/shared/bloc_observer.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'src/shared/styles/colors.dart';

Future<void> _firebasemssgbackgrounhandler(RemoteMessage message) async {
  Fluttertoast.showToast(
      msg:
          "This is a Toast message when app close and  toast show out side and when click into not the calling onmssg ",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      textColor: Colors.white,
      fontSize: 16.0);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // ignore: unused_local_variable
  var token = await FirebaseMessaging.instance.getToken();
//fore ground
  FirebaseMessaging.onMessage.listen((event) {
    print(event.data.toString());
    Fluttertoast.showToast(
        msg: "This is a Toast message when app open- inside ",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        fontSize: 16.0);
  });
//when click on noti to open app
  FirebaseMessaging.onMessageOpenedApp.listen((event) {
    print(event.data.toString());
    Fluttertoast.showToast(
        msg: "This is a Toast message when open -outside",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        textColor: Colors.white,
        fontSize: 16.0);
  });
  //back ground fcm
  FirebaseMessaging.onBackgroundMessage((_firebasemssgbackgrounhandler));

  Bloc.observer = MyBlocObserver();
  await setupLocator();

  runApp(const MyApp());
}

Widget? nextScreen;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => LoginCubit()),
          //BlocProvider(create: (context) => bookflyRegistCubit()),
          // BlocProvider(create: (context) => ReservationsCubit()),
          // BlocProvider(create: (context) => HotelCubit()),
        ],
        child: MaterialApp(
            color: primaryColor,
            debugShowCheckedModeBanner: false,
            title: 'ATS',
            theme: ThemeData(
              fontFamily: GoogleFonts.oswald().fontFamily,
              primarySwatch: Colors.red,
            ),
            home: const SplashScreeen()));
  }
}
