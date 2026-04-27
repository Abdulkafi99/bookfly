import 'package:bookfly/src/shared/components/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../shared/styles/colors.dart';
import 'cubit/BookFlyCubit.dart';

class AppLayout extends StatelessWidget {
  const AppLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Builder(
            builder: (context) => BlocProvider(
                  create: (context) => BookFlyCubit(),
                  child: BlocConsumer<BookFlyCubit, BookFlyState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return Scaffold(
                          appBar: AppBar(
                              leading: Image.asset("assets/images/icon.png"),
                              centerTitle: true,
                              backgroundColor: Colors.transparent,
                              elevation: 0.0,
                              actions: [
                                // IconButton(
                                //   onPressed: () {
                                //     navigateTo(context, const HotelScreen());
                                //   },
                                //   icon: const Icon(Icons.hotel),
                                //   iconSize: 22,
                                //   color: Colors.orangeAccent,
                                // )
                              ],
                              title: const Text(
                                "Book Fly",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: primary1Color,
                                  fontWeight: FontWeight.bold,
                                ),
                              )),
                          body: BookFlyCubit.get(context).screens[
                              BookFlyCubit.get(context).selectedScreenIndex],
                          bottomNavigationBar: Theme(
                            data: Theme.of(context)
                                .copyWith(canvasColor: Colors.white),
                            child: BottomNavigationBar(
                              showUnselectedLabels: true,
                              unselectedItemColor: Colors.grey[500],
                              selectedItemColor: primaryColor,
                              currentIndex:
                                  BookFlyCubit.get(context).selectedScreenIndex,
                              onTap: (index) {
                                BookFlyCubit.get(context).changeScreen(index);
                              },
                              items: const [
                                BottomNavigationBarItem(
                                    icon: Icon(Icons.home), label: 'Home'),
                                BottomNavigationBarItem(
                                    icon: Icon(Icons.travel_explore),
                                    label: "Destinations"),
                                BottomNavigationBarItem(
                                    icon: Icon(Icons.person), label: "Profile"),
                                BottomNavigationBarItem(
                                    icon: Icon(Icons.settings),
                                    label: "Settings")
                              ],
                            ),
                          ));
                    },
                  ),
                )));
  }
}
