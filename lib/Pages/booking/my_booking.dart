import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/screens.dart';
import 'package:http/http.dart' as http;

class MyBooking extends StatefulWidget {
  @override
  _MyBookingState createState() => _MyBookingState();
}

class _MyBookingState extends State<MyBooking> {
  String dropdownvalue1 = 'Thoothukudi';
  var items1 =  ['Thoothukudi','Chenni'];

  String dropdownvalue2 = 'Alwarthirunagari';
  var items2 =  [
    'Alwarthirunagari',
    'Karungulam',
    'Kayathar',
    'Kovilpatti',
    'Kovilpatti',
    'Pudur',
    'Sattankulam',
    'Srivaikundam',
    'Thoothukudi',
    'Tiruchendur',
    'Udangudi',
    'Vilathikulam',
  ];

  int selectedIndex = -1;
  int selectedItemIndex = -1;

  TextEditingController nameController = TextEditingController();
  TextEditingController issueController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();


  Future<void> _saveComplaint() async {
    try {
      var url = Uri.parse('http://20.219.102.181/add-complaint');
      var response = await http.post(
        url,
        headers: { 'Content-Type': 'application/json'},
        body: jsonEncode({
          'type': 'complaint',
          'name': nameController.text,
          'issue': issueController.text,
          'phone': phoneController.text,
          'email': emailController.text,
          'location_ward': dropdownvalue1,
          'location_address': dropdownvalue2,
          'description': issueController.text,
        }),
      );

      if (response.statusCode == 200) {
        print('Complaint saved successfully');

      } else {
        print('Failed to save complaint: ${response.statusCode}');
      }
    } on Exception catch (exception) {
      print('Exception occurred: $exception');
    } catch (error) {
      print('Error occurred: $error');
    }
  }


  // Future<void> _saveComplaint() async {
  //   try {
  //     var url = Uri.parse('http://20.219.102.181/add-complaint');
  //     var response = await http.post(
  //       url,
  //       headers: { 'Content-Type': 'application/json'},
  //       body: jsonEncode({
  //         'name': nameController.text,
  //         'issue': issueController.text,
  //         'location_ward': dropdownvalue1,
  //         'location_address': dropdownvalue2,
  //         'description': issueController.text,
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       print('Complaint saved successfully');
  //     } else {
  //       print('Failed to save complaint: ${response.statusCode}');
  //     }
  //   } on Exception catch (exception) {
  //     print('Exception occurred: $exception');
  //   } catch (error) {
  //     print('Error occurred: $error');
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: scaffoldBgColor,
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, 70),
          child: Container(

            width: MediaQuery.of(context).size.width,
            height: 70,
            color: primaryColor,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(
                  icon: Image.asset(
                    'assets/__left arrow.png',
                    width: 20,
                    height: 20,
                    fit: BoxFit.cover,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Text(
                    'Add new',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                 Container()
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10,),
                        Text('Name',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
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
                                controller: nameController,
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


                        Text('Complaint',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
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
                                controller: issueController,
                                decoration: const InputDecoration(
                                    hintText: 'Enter Your Issue ',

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

                        Text('Phone',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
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
                              child: TextFormField(keyboardType: TextInputType.number,
                                controller: phoneController,
                                decoration: const InputDecoration(
                                    hintText: 'Enter Your Number ',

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

                        Text('Email',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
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
                                controller: emailController,
                                decoration: const InputDecoration(
                                    hintText: 'Enter Your Email ',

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

                        Text('District',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10,bottom: 8),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: Color(0xffdbdbdb)
                              ),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(
                                  borderRadius: BorderRadius.circular(8),
                                  elevation: 1,
                                  dropdownColor:Colors.white,
                                  value: dropdownvalue1,
                                  style: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  icon: Icon(Icons.keyboard_arrow_down,color:Colors.black,size: 23,),
                                  items:items1.map((String items) {
                                    return DropdownMenuItem(
                                        value: items,
                                        child: Text(items)
                                    );
                                  }
                                  ).toList(),
                                  onChanged: (String? newValue){
                                    setState(() {
                                      dropdownvalue1 = newValue!;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8,),

                        Text('Panjayathu',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10,bottom: 8),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  width: 1,
                                  color: Color(0xffdbdbdb)
                              ),
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10.0), // Optional: Add border radius
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8.0,right: 8.0),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(
                                  menuMaxHeight: 250,
                                  borderRadius: BorderRadius.circular(8),
                                  elevation: 1,
                                  dropdownColor:Colors.white,
                                  value: dropdownvalue2,
                                  style: TextStyle(
                                    color: Color(0xff848484),
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                  ),
                                  icon: Icon(Icons.keyboard_arrow_down,color:Colors.black,size: 23,),
                                  items:items2.map((String items) {
                                    return DropdownMenuItem(
                                        value: items,
                                        child: Text(items)
                                    );
                                  }
                                  ).toList(),
                                  onChanged: (String? newValue){
                                    setState(() {
                                      dropdownvalue2 = newValue!;
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8,),

                        Text('Address',
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              color: Color(0xff333333),
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500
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
                                decoration: const InputDecoration(
                                    hintText: 'Enter Your Address',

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


                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.only(left: 15,right: 15,top: 0,bottom: 15),
                child: InkWell(
                  onTap: () {
                    _saveComplaint();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BottomBar(),
                      ),
                    );
                  },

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
                      'Save',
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
            ],
          ),
        ),
      ),
    );
  }




}
