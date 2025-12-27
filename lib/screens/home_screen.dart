import 'package:first_app/screens/result_screen.dart';
import 'package:first_app/widgets/custom_app_bar.dart';
import 'package:first_app/widgets/gender_container.dart';
import 'package:first_app/widgets/info_container.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale=false;
  bool isFemale=false;
  int height=100;
  int weight=30;
  int age=20;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 21),
        child: Column(
          children: [
            // gender row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GenderContainer(title: "Male",
                    icon: Icons.male,
                color:isMale?Colors.red :Color(0xff24263B),
                onTap:(){
                  setState(() {
                    isFemale=false;
                    isMale=!isMale;
                  });
                } ,
                ),
                SizedBox(width: 9),
                GenderContainer(title: "Female",
                    color:isFemale?Colors.red:Color(0xff24263B),
                    icon: Icons.female,
                onTap: (){
                 setState(() {
                   isMale=false;
                   isFemale=!isFemale;
                 });
                },
                ),
              ],
            ),
            SizedBox(height: 25),
            //height container
            Container(
              width: double.infinity,
              height: 189,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff333244),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Height",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: height.toString(),
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: "cm",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Slider(
                    min: 0,
                    max: 300,
                    activeColor: Color(0xffE83D67),
                    value: height.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        height=value.toInt();
                      });
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 29),
            //age, weight row
            Row(
              children: [
                InfoContainer(title: "Weight",
                    number: weight,
                increaseOnTap: (){
                  setState(() {
                    weight++;
                  });
                },
               decreaseOnTap: (){
                if(weight>30){
                  setState(() {
                    weight--;
                  });
                }
               },
                ),
                SizedBox(width: 9),
                InfoContainer(title: "Age",
                    number: age,
                increaseOnTap: (){
                  setState(() {
                    age++;
                  });
                },
                  decreaseOnTap: (){
                  if(age>10){
                    setState(() {
                      age--;
                    });
                  }
                  },

                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: InkWell(
        onTap: (){
         Navigator.push(context,MaterialPageRoute(builder: (value)=>ResultScreen()));
        },
        child: Container(
          height: 100,
          alignment: Alignment.center,
          color: Color(0xffE83D67),
          child: Text("Calculate",style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w600
          ),),
        ),
      ),
    );
  }
}


