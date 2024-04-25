import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:page_transition/page_transition.dart';
import 'package:urban_home/constant/constant.dart';
import 'package:urban_home/pages/home/api.dart';
import 'package:urban_home/pages/home/model.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {
  List data = [];
  late List<UserModel>? _userModel = [];
  @override
  void initState() {
    super.initState();
    fetchData();
    _getData();
  }

  void _getData() async {
    _userModel = (await ApiService().getUsers())!;
    Future.delayed(const Duration(seconds: 1)).then((value) => setState(() {}));
  }

  String dropdownvalue1 = 'Buy';
  var items1 =  ['Buy','1','2'];
  int currentIndex = 0;
  List<int> items = [1, 2, 3, 4, 5];


  Future<void> fetchData() async {
    try {
      final Map<String, String> headers = {
        'Content-Type': 'application/json',
      };

      final response = await http.get(
        Uri.parse("http://20.219.102.181/get-complaint"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final dynamic responseData = json.decode(response.body);
        setState(() {
          data = responseData;
          print("object");
          print(data);
        });
      } else {
        throw Exception('Failed to load data');
      }
    } catch (e) {
      print('Error: $e');
      // Handle errors here
    }
  }

  // Future<void> fetchData() async {
  //   final response = await http.get(Uri.parse("http://localhost:3000/get-complaint"));
  //   if (response.statusCode == 200) {
  //     final dynamic responseData = json.decode(response.body);
  //     if (responseData['status'] == 200) {
  //       setState(() {
  //         data = responseData['data'];
  //         print("object");
  //         print(data);
  //       });
  //     } else {
  //       throw Exception('Invalid data format from the API');
  //     }
  //   } else {
  //     throw Exception('Failed to load data');
  //   }
  // }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBgColor,
      body: ListView(
        children: [
          searchBar(),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    // Parse the createdAt String into a DateTime object
                    DateTime createdAt = DateTime.parse(item['createdAt']);
                    // Formatting date
                    String formattedDate = DateFormat('dd MMMM yyyy HH:mm').format(createdAt);
                    return Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [

                            Text( formattedDate ,style: TextStyle(
                                fontSize: 13,fontWeight: FontWeight.w500,color: primaryColor
                            ),),
                          ],
                        ),
                        SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: GestureDetector(
                            onTap: () {
                            },
                            child: Container(
                              margin : EdgeInsets.only(bottom: 10),
                              padding: EdgeInsets.all(10),
                              decoration : BoxDecoration (
                                color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xfff0f0f0), // Shadow color
                                      offset: Offset(
                                          0, 2), // Offset from the widget's position
                                      blurRadius: 2.0, // Spread of the shadow
                                      spreadRadius: 2.0, // Expands the shadow
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(15)
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            // Text("Post by : ",style: TextStyle(
                                            //     fontSize: 13,fontWeight: FontWeight.w500,color: Colors.black
                                            // ),),
                                            // SizedBox(width: 10,),
                                            Text(
                                             'Postby :  ' + item['name'],
                                              textAlign: TextAlign.center,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  color: blackColor,
                                                  fontSize: 16, fontWeight: FontWeight.w600),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: 20,),
                                      item['status'] != null && item['status']!.isNotEmpty
                                          ? Container(
                                        padding: EdgeInsets.only(left: 10, right: 10, top: 4, bottom: 4),
                                        decoration: BoxDecoration(
                                          color: primaryColor,
                                          borderRadius: BorderRadius.circular(30),
                                        ),
                                        child: Text(
                                          item['type']!,
                                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: whiteColor,),
                                        ),
                                      )
                                          : SizedBox.shrink(),

                                      // Container(
                                      //   padding: EdgeInsets.only(left: 10,right: 10,top: 4,bottom: 4),
                                      //   decoration:BoxDecoration(
                                      //       color: primaryColor,
                                      //     borderRadius: BorderRadius.circular(30)
                                      // ),
                                      //   child: Text(  item['status'] != null ? item['status']! : '',style: TextStyle(
                                      //       fontSize: 13,fontWeight: FontWeight.w500,color: whiteColor
                                      //   ),),
                                      // ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                  Text( item['issue'],style: TextStyle(
                                      fontSize: 16,fontWeight: FontWeight.w600,color: primaryColor
                                  ),),

                                  SizedBox(height: 10,),
                                  Row(
                                    children: [
                                      Text("Address : ",style: TextStyle(
                                          fontSize: 13,fontWeight: FontWeight.w500,color: Colors.black
                                      ),),
                                      SizedBox(width: 10,),
                                      Text(
                                        item['location_address'],
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Color(0xff303030),
                                            fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                  Row(
                                    children: [
                                      Text("Ward : ",style: TextStyle(
                                          fontSize: 13,fontWeight: FontWeight.w500,color: Colors.black
                                      ),),
                                      SizedBox(width: 10,),
                                      Text(
                                        item['location_ward'],
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            color: Color(0xff303030),
                                            fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                  Text( "Description",style: TextStyle(
                                      fontSize: 15,fontWeight: FontWeight.w600,color: Colors.black
                                  ),),
                                  SizedBox(height: 5,),
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            width: 1,
                                            color: Color(0xffDBDBDB)
                                        )
                                    ),
                                    child: Text( item['description'],style: TextStyle(
                                        fontSize: 13,fontWeight: FontWeight.w500,color: Colors.black
                                    ),),
                                  ),

                                ],
                              ),
                            ),
                          ),
                        ),


                      ],
                    );
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }


  searchBar() {
    return Container(
      padding: EdgeInsets.all(15),
      width: double.infinity,
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/__menu.png',
                width: 20,
                height: 20,
                fit: BoxFit.cover,
              ),
              InkWell(
                onTap: () {

                },
                child: Container(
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
                        Container(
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
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
class CustomDotsIndicator extends StatelessWidget {
  final int dotsCount;
  final double position;

  CustomDotsIndicator({
    required this.dotsCount,
    required this.position,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(dotsCount, (index) {
        bool isSelected = index == position.round();
        return Container(
          width: 10.0,
          height: 10.0,
          margin: EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? Color(0xff4f72d6) : Color(0xffdcdcdc),
              width: 1.0,
            ),
            color: isSelected ? Colors.transparent : Color(0xffdcdcdc),
          ),
        );
      }),
    );
  }
}