import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/screens.dart';



class Profile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  logoutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        // return object of type Dialog
        double width = MediaQuery.of(context).size.width;
        return Dialog(
          elevation: 0.0,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          child: Wrap(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(fixPadding * 2.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'You sure want to logout?',
                      style: black16BoldTextStyle,
                      textAlign: TextAlign.center,
                    ),
                    heightSpace,
                    heightSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: (width - fixPadding * 14.0) / 2,
                            padding: EdgeInsets.symmetric(vertical: fixPadding),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                width: 1.0,
                                color: primaryColor!,
                              ),
                              color: whiteColor,
                            ),
                            child: Text(
                              'Cancel',
                              style: black14MediumTextStyle,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Login(),
                              ),
                            );
                          },
                          child: Container(
                            width: (width - fixPadding * 14.0) / 2,
                            padding: EdgeInsets.symmetric(vertical: fixPadding),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              color: primaryColor,
                            ),
                            child: Text(
                              'Logout',
                              style: white14MediumTextStyle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff8f9fe),
      appBar: AppBar(
        centerTitle: true,
        elevation: 1.0,
        backgroundColor: primaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              'assets/__menu.png',
              width: 20,
              height: 20,
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Padding(
                padding: const EdgeInsets.only(right: 8.0,left: 8,top: 5,bottom: 5),
                child: Row(
                  children: [

                    Text(
                      'Post Complaint',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(width: 5,),
                    InkWell(
                      onTap: () {

                      },
                      child: Container(
                        padding: const EdgeInsets.only(right: 8.0,left: 8,top: 5,bottom: 5),
                        decoration: BoxDecoration(
                          color: Color(0xfffe5f55),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          'FREE',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          aboutUser(),
          InkWell(
            onTap: () => logoutDialog(),
            child: Container(
              margin: EdgeInsets.only(left: 15,right: 15,top: 15,bottom: 25),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(35.0),
                    child: Image.asset(
                      'assets/__Logout.png',
                      width: 20.0,
                      height: 20.0,
                    ),
                  ),
                  SizedBox(width: 10,),
                  Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 14.0,
                      color: Color(0xfffe5f55),
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  aboutUser() {
    return Padding(
      padding: const EdgeInsets.all(fixPadding * 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20,),
              ClipRRect(
                borderRadius: BorderRadius.circular(50.0),
                child: Image.asset(
                  'assets/2.jpg',
                  width: 90.0,
                  height: 90.0,
                ),
              ),
              SizedBox(height: 8,),
              Text(
                'New',
                style: TextStyle(
                  fontSize: 18.0,
                  color: blackColor,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
              // Text(
              //   '+91 9876543210',
              //   style: TextStyle(
              //     fontSize: 11.0,
              //     color: Color(0xff929293),
              //     fontWeight: FontWeight.w500,
              //     fontFamily: 'Poppins',
              //   ),
              // ),    // Text(
              //   '+91 9876543210',
              //   style: TextStyle(
              //     fontSize: 11.0,
              //     color: Color(0xff929293),
              //     fontWeight: FontWeight.w500,
              //     fontFamily: 'Poppins',
              //   ),
              // ),
              SizedBox(height: 10,),
            ],
          ),
          // InkWell(
          //   onTap: () {
          //     Navigator.push(
          //       context,
          //       PageTransition(
          //         type: PageTransitionType.rightToLeft,
          //         child: EditProfile(),
          //       ),
          //     );
          //   },
          //   borderRadius: BorderRadius.circular(20.0),
          //   child: Container(
          //     width: 40.0,
          //     height: 40.0,
          //     alignment: Alignment.center,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(20.0),
          //       color: primaryColor,
          //     ),
          //     child: Icon(
          //       Icons.edit,
          //       size: 24.0,
          //       color: whiteColor,
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  about() {
    return Container(
       margin: EdgeInsets.only(left: 15,right: 15,top: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(35.0),
                child: Image.asset(
                  'assets/__leads.png',
                  width: 20.0,
                  height: 20.0,
                ),
              ),
              SizedBox(width: 10,),
              Text(
                'My Leads',
                style: TextStyle(
                  fontSize: 14.0,
                  color: Color(0xff333333),
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }


  settingTile(title) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          fixPadding * 2.0, fixPadding, fixPadding * 2.0, 0.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: black14MediumTextStyle,
              ),
              Icon(
                Icons.keyboard_arrow_right,
                size: 16.0,
                color: blackColor,
              ),
            ],
          ),
          heightSpace,
          Container(
            width: double.infinity,
            height: 1.0,
            color: greyColor,
          ),
        ],
      ),
    );
  }
}
