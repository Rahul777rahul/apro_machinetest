import 'package:flutter/material.dart';
import 'package:laundry_service/Screens/washandfold.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.house,color: const Color.fromARGB(255, 6, 157, 132),),
                  Text("Hometown",style: TextStyle(fontSize: 30),),
                  Icon(Icons.arrow_downward)
                ],
              ),
              Text("U Building,Kunnamkulam,guruvayoor road..",style: TextStyle(fontSize: 10,color: Colors.grey),)
            ],
          ),

          
        ],
      ),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart)),
        IconButton(onPressed: (){}, icon: Icon(Icons.notifications)),
      ],
      ),
      body: Padding(padding: EdgeInsets.all(10),
       child: SingleChildScrollView(
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10,),
            Text("Hey Rahul!",style: TextStyle(fontSize: 15,color: const Color.fromARGB(255, 6, 157, 132),),),
            Text("What would you like to wash today?",style: TextStyle(fontSize: 30),),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>AddCart()));
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color.fromARGB(255, 177, 255, 218),
                      ),
                    ),
                    Text("Wash & Fold")
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color.fromARGB(255, 203, 255, 255),
                      ),
                    ),
                    Text("Wash & Iron")
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color.fromARGB(255, 237, 155, 251),
                      ),
                    ),
                    Text("Dry Cleaning")
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color.fromARGB(255, 248, 196, 196),
                      ),
                    ),
                    Text("Bed & Bath")
                  ],
                )
              ],
            ),
            SizedBox(height: 20,),
            Center(
        child: Container(
          
          width: 500,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color.fromARGB(255, 104, 235, 213),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Get ₹100 off on your',
                  style: TextStyle(fontSize: 18.0,color: Colors.white,fontWeight: FontWeight.bold),
                ),
                Text(
                  'First Order',
                  style: TextStyle(fontSize: 18.0,color: Colors.white,fontWeight: FontWeight.bold),
                ),
                Text(
                  'on your order above ₹299 ',
                  style: TextStyle(fontSize: 15.0,color: Colors.white),
                ),
                SizedBox(height: 8.0), 
                TextButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white
                    
                  ),
                  child:  Text('Order Now',style: TextStyle(color: Colors.black),),
                  onPressed: () {
                    
                  },
                ),
              ],
            ),
          ),
        ),
            ),
            SizedBox(height: 20,),
            Text("Special Services"),
            SizedBox(height: 20,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Stain"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Blankets"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Jackets")
                  ],
                ),
                Column(
                  children: [
                    CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("HandWash"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),

                        Text("Home Items"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),

                        Text("BabyWear")

                  ],
                ),
                Column(
                  children: [
                    CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Ironing"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Ethnic Wears"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Eco-Friendly"),
                  ],
                ),
                Column(
                  children: [
                    CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Shoes"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Bags"),
                        SizedBox(height: 10,),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: const Color.fromARGB(255, 213, 237, 248),
                        ),
                        SizedBox(height: 5,),
                        Text("Special Care")

                  ],
                )
              ],
            ),


          ],
         ),
       ),
      ),
    );
  }
}