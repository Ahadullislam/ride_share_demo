import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductsScreen> {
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
                    Text(
                      "Full Name",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
                selectedColor: Color(0XFF584CF4),
                selected: true,
                onTap: () {
                  Navigator.pushNamed(context, '/home');
                },
              ),
              ListTile(
                leading: Icon(Icons.shopping_cart),
                title: Text("Products"),
                onTap: () {
                  Navigator.pushNamed(context, '/products');
                },
              ),
              ListTile(
                leading: Icon(Icons.shop),
                title: Text("Shop"),
                onTap: () {
                  Navigator.pushNamed(context, '/shop');
                },
              ),
              ListTile(
                leading: Icon(Icons.group),
                title: Text("Community"),
                onTap: () {
                  Navigator.pushNamed(context, '/community');
                },
              ),
              ListTile(
                leading: Icon(Icons.health_and_safety_outlined),
                title: Text("Care"),
                onTap: () {
                  Navigator.pushNamed(context, '/care');
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
                onTap: () {
                  Navigator.pushNamed(context, '/settings');
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Color(0XFF584CF4),
        foregroundColor: Colors.white,
        title: const Text(
          "Products",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(
              onPressed: () {},
              icon: Badge.count(
                count: 2,
                child: Icon(Icons.shopping_cart_outlined),
              )
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border_outlined),
          ),
        ],
      ),
      body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Bike Name",
                    style: TextStyle(
                      color: Color(0XFF222222),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Change",
                      style: TextStyle(
                        color: Color(0XFF584CF4),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              SizedBox(
                height: 250,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset("assets/images/image7.png", width: 170, height: 130,),
                        ElevatedButton(
                            onPressed: (){},
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size(70,50),
                              backgroundColor: Color(0XFF584CF4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.connected_tv, color: Colors.white, size: 20),
                                SizedBox(width: 5),
                                Text("Connect", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500))
                            ]
                            )
                        )
                      ]
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("570 KM", style: TextStyle(color: Color(0XFF584CF4), fontSize: 20, fontWeight: FontWeight.w400 ),),
                        Text("65 KMPH", style: TextStyle(color: Color(0XFF584CF4), fontSize: 20, fontWeight: FontWeight.w400 ),),
                        Text("154 ", style: TextStyle(color: Color(0XFF584CF4), fontSize: 20, fontWeight: FontWeight.w400 ),),
                      ]
                    ),
                    SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("Distance", style: TextStyle(color: Color(0XFF222222), fontSize: 16, fontWeight: FontWeight.w300 ),),
                        Text("Top Speed", style: TextStyle(color: Color(0XFF222222), fontSize: 16, fontWeight: FontWeight.w300 ),),
                        Text("Rides", style: TextStyle(color: Color(0XFF222222), fontSize: 16, fontWeight: FontWeight.w300 ),),
                      ]
                    ),
                  ]
                ),
              ),
              //SizedBox(height: 5),
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      GridView(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 8,
                            childAspectRatio: 2,
                          ),
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          children: [
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/tour.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("My Tours", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/bike.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("My Rides", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/settings.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Settings", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/services.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Service", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/files.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Digi Docs", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/expert.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Expert Visit", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/location.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("P-Location", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/find_location.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Find Location", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/maintanence.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Maintenance", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/troubleshoot.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Troubleshoot", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/loyality.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Loyalty", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                            ElevatedButton(
                                onPressed: (){},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/images/grid/info.png",
                                        width: 50,
                                        height: 40,
                                        fit: BoxFit.cover,),
                                      SizedBox(width: 5,),
                                      Text("Vehical Info", style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold)),
                                    ]
                                )
                            ),
                          ]
                      )
                    ]
                  ),
              )
            ]
          )
      ),
    );
  }
}
