import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/screens.dart';
import 'dart:async';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Register extends StatefulWidget {
  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool isClicked = false;
  bool isClicked1 = false;
  bool isClicked2 = false;

  loadingDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        // return object of type Dialog
        return Dialog(
          elevation: 0.0,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          child: Wrap(
            children: [
              Container(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SpinKitRing(
                      color: primaryColor!,
                      size: 40.0,
                      lineWidth: 1.2,
                    ),
                    SizedBox(height: 25.0),
                    Text(
                      'Please Wait..',
                      style: grey14MediumTextStyle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
    Timer(
        Duration(seconds: 3),
            () => Navigator.push(
            context,
            PageTransition(
                duration: Duration(milliseconds: 600),
                type: PageTransitionType.fade,
                child: BottomBar())));
  }
@override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: scaffoldBgColor,
        body: ListView(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/__Register.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 20,),
                Text(
                  'Register!',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Color(0xffa2a3a3),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 8.0),
                Text(
                  'Lets get Started',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Color(0xff333333),
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 8.0),
                Padding(
                  padding: const EdgeInsets.only(left: 15,right: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      SizedBox(height: 20,),
                      Text('Name',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Color(0xff333333),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,bottom: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 1,
                                color: Color(0xffdbdbdb)
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 15.0,left: 15),
                            child: TextFormField(
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                              decoration: const InputDecoration(
                                  hintText: 'Enter Your Name',

                                  suffixStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),

                                  hintStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent, // Remove the border
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                      ))
                              ),

                              validator: (value) {
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8,),

                      Text('Phone Number',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Color(0xff333333),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,bottom: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 1,
                                color: Color(0xffdbdbdb)
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 15.0,left: 15),
                            child: TextFormField(
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                              decoration: const InputDecoration(
                                  hintText: 'Enter Phone Number',

                                  suffixStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),

                                  hintStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent, // Remove the border
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                      ))
                              ),

                              validator: (value) {
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8,),

                      Text('Email Address',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Color(0xff333333),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10,bottom: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 1,
                                color: Color(0xffdbdbdb)
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 15.0,left: 15),
                            child: TextFormField(
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                              decoration: const InputDecoration(
                                  hintText: 'Enter Email Address',

                                  suffixStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),

                                  hintStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent, // Remove the border
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                      ))
                              ),

                              validator: (value) {
                                return null;
                              },

                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8,),

                      Text('Password',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Color(0xff333333),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8,bottom: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 1,
                                color: Color(0xffdbdbdb)
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: TextFormField(
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                              decoration: const InputDecoration(
                                  hintText: 'Enter Password',
                                  suffixIcon:  Padding(
                                    padding: EdgeInsets.all(15.0),
                                    child: ImageIcon(
                                      AssetImage('assets/__eye.png',),
                                      // color: Color(0xff479543),
                                      size: 7, // Icon size
                                    ),
                                  ),
                                  hintStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent, // Remove the border
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                      ))
                              ),


                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15,),

                      Text('Confirm Password',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: 'Poppins',
                          color: Color(0xff333333),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8,bottom: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 1,
                                color: Color(0xffdbdbdb)
                            ),
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: TextFormField(
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),

                              decoration: const InputDecoration(
                                  hintText: 'Enter Confirm Password',
                                  suffixIcon:  Padding(
                                    padding: EdgeInsets.all(15.0),
                                    child: ImageIcon(
                                      AssetImage('assets/__eye.png',),
                                      // color: Color(0xff479543),
                                      size: 7, // Icon size
                                    ),
                                  ),
                                  hintStyle: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.transparent, // Remove the border
                                    ),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                      ))
                              ),


                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 35,),


                      Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
                        child: InkWell(
                          onTap: () => loadingDialog(),
                          // onTap: () {
                          //   Navigator.push(
                          //     context,
                          //     PageTransition(
                          //       type: PageTransitionType.rightToLeft,
                          //       child: Register(),
                          //     ),
                          //   );
                          // },
                          borderRadius: BorderRadius.circular(20.0),
                          child: Container(
                            width: double.infinity,
                            height: 50.0,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              color: primaryColor,
                            ),
                            child: Text(
                              'Register',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Poppins',
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Have an Account Already?',
                            textAlign: TextAlign.start,
                            style: TextStyle(fontFamily: 'Poppins',
                              color: Color(0xff333333),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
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
                            child: Text('Login',
                              textAlign: TextAlign.start,
                              style: TextStyle(fontFamily: 'Poppins',
                                color: primaryColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20,),
                    ],
                  ),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

}
