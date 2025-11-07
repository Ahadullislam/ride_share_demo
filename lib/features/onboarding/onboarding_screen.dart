import 'package:flutter/material.dart';

import '../../routes/routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.all(25),
          child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/Navigation.png",
                // width: 200,
                // height: 200,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 100),
              Text("Assist with Navigation", style: TextStyle(color: Color(0xFF584CF4), fontSize: 25),),
              SizedBox(height: 25),
              Text("Use real-time route information to schedule", style: TextStyle(color: Colors.grey, fontSize: 15),),
              Text("your ride", style: TextStyle(color: Colors.grey, fontSize: 15),),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.circle, color: Color(0xFF584CF4), size: 10),
                  SizedBox(width: 5),
                  Icon(Icons.circle, color: Colors.grey, size: 10),
                  SizedBox(width: 5),
                  Icon(Icons.circle, color: Colors.grey, size: 10),
                ]
              ),
              SizedBox(height: 150),
              ElevatedButton(
                  onPressed: (){
                    Navigator.pushNamed(context, AppRoutes.login);
                  },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF584CF4),
                  fixedSize: Size(350, 50),
                  elevation: 20,
                  //padding: EdgeInsets.symmetric(horizontal: 150, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                  child: Text("Next", style: TextStyle(color: Colors.white, fontSize: 20),),
              ),
            ]
          ),
        ),
      ),
    );
  }
}
