import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/screens.dart';
import 'dart:async';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class AdminLogin extends StatefulWidget {
  @override
  _AdminLoginState createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  bool isChecked = false;

  DateTime? currentBackPressTime;
  String phoneNumber = '';
  String? phoneIsoCode;
  final TextEditingController controller = TextEditingController();
  String initialCountry = 'IN';
  PhoneNumber number = PhoneNumber(isoCode: 'IN');
  void onPhoneNumberChange(
      String number, String internationalizedPhoneNumber, String isoCode) {
    setState(() {
      phoneNumber = number;
      phoneIsoCode = isoCode;
    });
  }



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
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20,),

                    Image.asset(
                      'assets/logo.jpeg',
                      width: 200,
                      height: 200,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 20,),
                    Text(
                      'Welcome Back!',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Color(0xffa2a3a3),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 8.0),
                    Text(
                      'Log In To Continue',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Color(0xff333333),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),


                    SizedBox(height: 50,),

                    Padding(
                      padding: const EdgeInsets.only(left: 15,right: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login()));
                            },
                            child: Column(
                              children: [
                                Text("User Login",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),),
                                SizedBox(height: 5,),
                                Container(
                                  width: 60,height: 2,
                                  color: Colors.transparent,
                                )
                              ],
                            ),
                          ),
                          SizedBox(width: 20,),
                          InkWell(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(builder: (context) => AdminLogin()));
                            },
                            child: Column(
                              children: [
                                Text("Admin Login",  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13
                                ),),
                                SizedBox(height: 5,),
                                Container(
                                  width: 60,height: 2,
                                  color: primaryColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.only(left: 15,right: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 8,),
                          Text('Email Address',
                            textAlign: TextAlign.start,
                            style: TextStyle(fontFamily: 'Poppins',
                              color: Color(0xff333333),
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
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
                                      hintText: 'Email Address',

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
                              fontWeight: FontWeight.w400,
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

                        ],
                      ),
                    ),

                    SizedBox(height: 20,),
                    Column(
                      children: [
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
                                'Login',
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
                            Text('Dont Have an Account?',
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
                                    builder: (context) => Register(),
                                  ),
                                );
                              },
                              child: Text(' Register',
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
                        SizedBox(height: 25,),
                      ],
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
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
}
