import 'package:bookfly/src/layout/cubit/BookFlyCubit.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../shared/components/components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<BookFlyCubit, BookFlyState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            body: SingleChildScrollView(
              child: Stack(alignment: Alignment.topCenter, children: [
                SizedBox(
                  height: 140,
                  width: size.width,
                  child:
                      Image.asset("assets/images/76827.jpg", fit: BoxFit.cover),
                ),
                Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 15),
                      height: 120,
                      width: size.width,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          buildCard(
                              label: "Tourist Reservations",
                              image: "assets/images/world-map-svgrepo-com.png",
                              onTap: () {
                                // navigateTo(
                                //   context,
                                //  const ReservationsScreen(
                                //   type: 'tourist',
                                // ));
                              },
                              context: context),
                          buildCard(
                              label: "Academic Reservations",
                              image:
                                  "assets/images/academic-education-graduate-svgrepo-com.png",
                              onTap: () {
                                // navigateTo(
                                //  context,
                                // const ReservationsScreen(
                                //  type: 'academic',
                                //));
                              },
                              context: context),
                          buildCard(
                              label: "Sport Reservations",
                              image:
                                  "assets/images/football-stadium-2-svgrepo-com.png",
                              onTap: () {
                                // navigateTo(
                                //   context,
                                // const ReservationsScreen(
                                //    type: 'sport',
                                // ));
                              },
                              context: context),
                          buildCard(
                              label: "Hospital Reservations",
                              image: "assets/images/hospital-svgrepo-com.png",
                              onTap: () {
                                // navigateTo(
                                //   context,
                                //  const ReservationsScreen(
                                //  type: 'hospital',
                                //));
                              },
                              context: context),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    Material(
                      elevation: 1,
                      child: Container(
                        height: 500,
                        width: size.width,
                        color: Colors.white,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 10, left: 12),
                              child: Text("Top Tourist Destinations"),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 8),
                              height: 150,
                              width: size.width,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  buildInk(
                                      label: "Syria",
                                      image: "assets/images/syria.png",
                                      size: size,
                                      context: context),
                                  buildInk(
                                      label: "Russia",
                                      image: "assets/images/russia.png",
                                      size: size,
                                      context: context),
                                  buildInk(
                                      label: "Germany",
                                      image: "assets/images/germany.png",
                                      size: size,
                                      context: context),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 40,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Container(
                                  child: CarouselSlider(
                                options: CarouselOptions(
                                  aspectRatio: 1.8,
                                  enlargeCenterPage: true,
                                  enableInfiniteScroll: true,
                                  initialPage: 1,
                                  autoPlay: true,
                                  scrollDirection: Axis.vertical,
                                  viewportFraction: 1.0,
                                  enlargeStrategy:
                                      CenterPageEnlargeStrategy.zoom,
                                ),
                                items: imgList
                                    .map((item) => Container(
                                          child: Center(
                                              child: Image.asset(
                                            item,
                                            fit: BoxFit.cover,
                                            width: 1500,
                                            height: 400,
                                          )),
                                        ))
                                    .toList(),
                              )),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ]),
            ),
          );
        });
  }
}

Widget buildCard(
        {required BuildContext context,
        required String label,
        required String image,
        void Function()? onTap}) =>
    SizedBox(
        width: 70,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          shadowColor: Colors.grey,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            autofocus: true,
            onTap: onTap,
            child: Ink(
              color: Colors.white,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: SizedBox(
                          child: Image.asset(
                            image,
                            width: 50,
                            height: 50,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                        flex: 1,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                          child: Text(
                            label,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Color(0xFF535353),
                                fontSize: 12,
                                fontWeight: FontWeight.bold),
                          ),
                        )),
                  ]),
            ),
          ),
        ));

Widget buildInk({
  required BuildContext context,
  required String label,
  required String image,
  required Size size,
}) =>
    Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      shadowColor: Colors.grey,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        autofocus: true,
        onTap: () {},
        child: Ink(
          color: Colors.white,
          child: Container(
            height: 150,
            width: size.width * 0.28,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 100),
                child: Text(
                  label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20),
                ),
              ),
            ),
          ),
        ),
      ),
    );
final List<String> imgList = [
  'assets/images/damas.jpg',
  'assets/images/ruus.jpg',
  'assets/images/ger.jpg',
];
final List<Widget> imageSliders = imgList
    .map((item) => Container(
          child: Container(
            margin: EdgeInsets.all(5.0),
            child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                child: Stack(
                  children: <Widget>[
                    Image.network(
                      item,
                      fit: BoxFit.cover,
                      width: 1000.0,
                      height: 200,
                    ),
                    Positioned(
                      bottom: 0.0,
                      left: 0.0,
                      right: 0.0,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(00, 0, 0, 0),
                              Color.fromARGB(0, 0, 0, 0)
                            ],
                            begin: Alignment.bottomLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
          ),
        ))
    .toList();
