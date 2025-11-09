import 'package:flutter/material.dart';

class CareScreen extends StatefulWidget {
  const CareScreen({super.key});

  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SafeArea(
        top: false,
        child: Drawer(
            elevation: 10,
            child: ListView(
                padding: EdgeInsets.symmetric(vertical: 10),
                children: [
                  SizedBox(height: 30),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Color(0XFF584CF4),
                      // borderRadius: BorderRadius.only(
                      //   bottomLeft: Radius.circular(20),
                      //   bottomRight: Radius.circular(20),
                      //   topLeft: Radius.circular(20),
                      //   topRight: Radius.circular(20),
                      // )
                    ),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 20),
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: AssetImage("assets/images/profile.png"),
                          ),
                          SizedBox(height: 10),
                          Text("Full Name", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500),)
                        ]
                    ),
                  ),
                  ListTile(
                      leading: Icon(Icons.home),
                      title: Text("Home"),
                      selectedColor: Color(0XFF584CF4),
                      selected: true,
                      onTap: (){}
                  ),
                  ListTile(
                      leading: Icon(Icons.shopping_cart),
                      title: Text("Products"),
                      onTap: (){}
                  ),
                  ListTile(
                      leading: Icon(Icons.shop),
                      title: Text("Shop"),
                      onTap: (){}
                  ),
                  ListTile(
                      leading: Icon(Icons.group),
                      title: Text("Community"),
                      onTap: (){}
                  ),
                  ListTile(
                      leading: Icon(Icons.health_and_safety_outlined),
                      title: Text("Care"),
                      onTap: (){
                        Navigator.pushNamed(context, '/care');
                      }
                  ),
                  ListTile(
                      leading: Icon(Icons.settings),
                      title: Text("Settings"),
                      onTap: (){}
                  ),
                  ListTile(
                      leading: Icon(Icons.logout),
                      title: Text("Logout"),
                      onTap: (){}
                  ),
                ]
            )
        ),
      ),
      appBar: AppBar(
          backgroundColor: Color(0XFF584CF4),
          foregroundColor: Colors.white,
          title: const Text("Care", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500),),
          actions: [
            IconButton(onPressed: (){}, icon: Icon(Icons.search)),
            IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart_outlined)),
            IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border_outlined)),
          ]
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Bike Name", style: TextStyle(color: Color(0XFF222222), fontSize: 16, fontWeight: FontWeight.w500)),
                TextButton(onPressed: (){},
                    child: Text("Change", style: TextStyle(color: Color(0XFF584CF4),fontSize: 15,fontWeight: FontWeight.w400))
                )
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Care Recommendations", style: TextStyle(color: Color(0XFF222222), fontSize: 18, fontWeight: FontWeight.w500)),
                TextButton(onPressed: (){
                  Navigator.pushNamed(context, '/care');
                },
                    child: Text("View All >", style: TextStyle(color: Color(0XFF584CF4),fontSize: 16,fontWeight: FontWeight.w400))
                )
              ],
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 120,
                    height: 130,
                    child: Column(
                        children: [
                          Image.asset(
                            'assets/images/Rectangle 334.png', width: 120,
                            height: 100,
                            alignment: Alignment.center,),
                          Text(
                              "Spark Plug", textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500))
                        ]),
                  ),
                  SizedBox(
                      width: 120,
                      height: 130,
                      child: Column(
                          children: [
                            Image.asset(
                              'assets/images/Rectangle 335.png', width: 120,
                              height: 100,
                              alignment: Alignment.center,),
                            Text("Clutch Shoe", textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500))
                          ]),
                    ),
                  SizedBox(
                    width: 120,
                    height: 130,
                    child: Column(
                        children: [
                          Image.asset(
                            'assets/images/Rectangle 336.png', width: 120,
                            height: 100,
                            alignment: Alignment.center,),
                          Text("Hose Fuel", textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500))
                        ]),
                  ),
                ]
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Buy Service Packages", style: TextStyle(color: Color(0XFF222222), fontSize: 18, fontWeight: FontWeight.w500)),
                TextButton(onPressed: (){
                  Navigator.pushNamed(context, '/care');
                },
                    child: Text("View All >", style: TextStyle(color: Color(0XFF584CF4),fontSize: 16,fontWeight: FontWeight.w400))
                )
              ],
            ),
            GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 10,
                //childAspectRatio: 0.8,
              ),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                Container(
                  // height: 200,
                  // width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/Rectangle 317.png',
                        width: 175,
                        height: 120,
                        alignment: Alignment.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Annual Maintenance",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "৳ 900",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: "  ৳ 1000",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            TextSpan(
                              text: " 10% off",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  // height: 200,
                  // width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/Rectangle 318.png',
                        width: 175,
                        height: 120,
                        alignment: Alignment.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Annual Maintenance",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "৳ 1350",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: "  ৳ 1500",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            TextSpan(
                              text: " 10% off",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  // height: 200,
                  // width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/Rectangle 319.png',
                        width: 175,
                        height: 120,
                        alignment: Alignment.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Annual Maintenance",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "৳ 900",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: "  ৳ 1000",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            TextSpan(
                              text: " 10% off",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  // height: 200,
                  // width: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/Rectangle 320.png',
                        width: 175,
                        height: 120,
                        alignment: Alignment.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Annual Maintenance",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "৳ 1350",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextSpan(
                              text: "  ৳ 1500",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 15,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            TextSpan(
                              text: " 10% off",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          ]
        ),
      ),
    );
  }
}
