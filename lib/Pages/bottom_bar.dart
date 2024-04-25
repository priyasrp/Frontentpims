import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/screens.dart';


class BottomBar extends StatefulWidget {
  final int? index;

  const BottomBar({Key? key, this.index}) : super(key: key);
  @override
  _BottomBarState createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  DateTime? currentBackPressTime;
  int? currentIndex;
  @override
  void initState() {
    super.initState();

    if (widget.index != null) {
      setState(() {
        currentIndex = widget.index;
      });
    } else {
      setState(() {
        currentIndex = 1;
      });
    }
  }

  changeIndex(index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 8.0,right: 8,bottom: 8),
        child: Material(
          elevation: 0,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(
                height: (Platform.isAndroid) ? 76.0 : 90.0,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Color(0xff08122e),
                  borderRadius: BorderRadius.circular(20)
                ),
                padding: EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    bottomBarItem(index: 1, imageUrl: 'assets/__home.png', label: 'Home'),
                    // bottomBarItem(index: 2, imageUrl: 'assets/__discover.png', label: 'Explore'),
                    bottomBarItem(index: 3, imageUrl: 'assets/__Add-blue.png', label: 'Post Add'),
                    // bottomBarItem(index: 4, imageUrl: 'assets/__notification.png', label: 'Notification'),
                    bottomBarItem(index: 5, imageUrl: 'assets/__profile-09.png', label: 'Profile'),
                  ],
                ),

              ),
              Container(
                width: double.infinity,
                height: 110,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Positioned(
                      bottom: 35,
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                PageTransition(
                                  type: PageTransitionType.rightToLeft,
                                  child: MyBooking(),
                                ),
                              );
                            },
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                  color: primaryColor,
                                  border: Border.all(
                                      width: 2,
                                      color: Colors.white
                                  ),
                                  borderRadius: BorderRadius.circular(50)
                              ),
                              child: Center(child: Image.asset("assets/__Add.png",width: 17,height: 17,)),
                            ),
                          ),
                          SizedBox(height: 4,),
                          Container(
                            padding: EdgeInsets.only(left: 8,right: 8,top: 3,bottom: 3),
                            decoration: BoxDecoration(
                                color: Color(0xfffe5f55),
                                borderRadius: BorderRadius.circular(30)
                            ),

                            child: Text('FREE',
                              style: TextStyle(
                                  color: whiteColor,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w500
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      body: WillPopScope(
        child: (currentIndex == 1)
            ? HomePage()
            : (currentIndex == 2)
                ? MyBooking()
                : (currentIndex == 3)
                    ? MyBooking()
                    : (currentIndex == 4)
                        ? UrbanHomeCash()
                        : Profile(),
        onWillPop: () async {
          bool backStatus = onWillPop();
          if (backStatus) {
            exit(0);
          }
          return false;
        },
      ),
    );
  }

  onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(
        msg: 'Press Back Once Again to Exit.',
        backgroundColor: Colors.black,
        textColor: whiteColor,
      );
      return false;
    } else {
      return true;
    }
  }

  Widget bottomBarItem({required int index, required String imageUrl, required String label}) {
    final isCenter = index == 3;

    return Column(
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          icon: isCenter
              ? Image.asset(
            imageUrl,
            width: 25.0,
            height: 25.0,
            fit: BoxFit.cover,
            color: blackColor, // Set your desired color for the center icon
          )
              : Image.asset(
            imageUrl,
            width: 25.0,
            height: 25.0,
            fit: BoxFit.cover,
            color: (index == currentIndex) ? whiteColor : greyColor,
          ),
          onPressed: () => changeIndex(index),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.0,
            fontWeight: FontWeight.w400,
            color: (index == currentIndex) ? whiteColor : greyColor,
          ),
        ),
      ],
    );
  }

}
