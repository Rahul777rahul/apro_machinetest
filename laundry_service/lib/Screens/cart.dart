import 'package:flutter/material.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Your Cart",style: TextStyle(fontSize: 20),),
        centerTitle: true,
        backgroundColor: Colors.white,

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(padding: EdgeInsetsGeometry.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Your Basket"),
                SizedBox(height: 20,),
                Column(
                  children: [
                    ListTile(
                      title: Text("Shirt x 3"),
                      trailing: Text("₹59",style: TextStyle(color: Colors.grey),),
                    ),
                    Divider(),
                    ListTile(
                      title: Text("T Shirt x 3"),
                      trailing: Text("₹59",style: TextStyle(color: Colors.grey),),
                    ),
                    Divider(),
                    ListTile(
                      title: Text("Shirt x 3"),
                      trailing: Text("₹59",style: TextStyle(color: Colors.grey),),
                    ),
                    Divider()
                    
                  ],
                ),
                Text("What do you need your Delivery?")
                //3container
              ],
            ),
            ),
        
            Container(
              height: 70,
              width: 600,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 170, 253, 241)
              ),
              child: Center(
                child: ListTile(
                  title: Text("Coupons and offers"),
                
                  leading: Icon(Icons.money_off_csred_sharp,color: const Color.fromARGB(255, 2, 190, 140),),
                  trailing: TextButton(onPressed: (){}, child: Text("4 offers >",style: TextStyle(color: const Color.fromARGB(255, 19, 209, 155)),)),
                ),
              ),
            ),
        
            Padding(padding: EdgeInsetsGeometry.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Payment Summary"),
                ListTile(
                  title:Text("Item Total"),
                  trailing: Text("₹400"),
                ),
                ListTile(
                  title:Text("Item Total"),
                  trailing: Text("₹400"),
                ),
                Divider(),
                ListTile(
                  title:Text("Total Amount to Pay",style: TextStyle(color: const Color.fromARGB(255, 62, 247, 213)),),
                  trailing: Text("₹400",style: TextStyle(color: const Color.fromARGB(255, 62, 247, 213))),
                ),
                SizedBox(height: 30,),
                Text("Cancellation Policy",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
                SizedBox(height: 10,),
                Text("Free cancellation if done more than 2 hrs before the service or delivery agent is arrived. A fee will be charges otherwise"),
                SizedBox(height: 10,),
                TextButton(
                  
                  onPressed: (){}, child: Text("Read full policy")),
                SizedBox(height: 20,),
                Text("Add a tip to the Professional"),

                //4 conntainers
                Text("100% of the tip goes to the Professional")
                
              ],
            ),
            
            ),
            buildBottomCartBar(),
          ],
        ),
      ),

      
    );
  }
  Widget buildBottomCartBar() {
  return Container(
    
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12, 
          blurRadius: 10, 
          offset: const Offset(0, -2), 
        )
      ],
    ),
    child: SizedBox(
      width: double.infinity, 
      height: 55,
      child: ElevatedButton(
        onPressed: () { 
showModalBottomSheet<void>(
  context: context,
  builder: (BuildContext context) {
    return Container(
      height: 300, 
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Fits height to content
        children:[
          ListTile(
            title: Text("Saved Address"),
            trailing: IconButton(onPressed: ()=>Navigator.pop(context), icon: Icon(Icons.cancel)),
          ),
          TextButton(onPressed: (){}, child: Text("+ Add another address")),
          Divider(),
          ListTile(
            leading: Radio(value: null),
            title: Text("Home"),
            subtitle: Text("Indeevaram building, koratty   infopark,Indeevaram building,koratty infopar,india ph:+91 123456791"),
            trailing: IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)),
          ),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 120,vertical: 20),
            backgroundColor: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
                    ),
                    child: const Text(
            "Proceed to Check out", 
            style: TextStyle(
              color: Colors.white, 
              fontSize: 16, 
              fontWeight: FontWeight.bold,
            ),
                    ),
              onPressed: (){

                Navigator.pop(context);

                showModalBottomSheet(
    context: context,
    isScrollControlled: true, // Necessary for the GridView height
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => const SlotPickerSheet(),
  );
              } ,
            ),
          ),
        ],
      ),
    );
  },
);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 0,
        ),
        child: const Text(
          "Add Address & Slot", 
          style: TextStyle(
            color: Colors.white, 
            fontSize: 16, 
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}


}
class SlotPickerSheet extends StatefulWidget {
  const SlotPickerSheet({super.key});

  @override
  State<SlotPickerSheet> createState() => _SlotPickerSheetState();
}

class _SlotPickerSheetState extends State<SlotPickerSheet> {
  int selectedDateIndex = 0;
  String selectedTime = "10:00 AM";

  final List<String> timeSlots = [
   
    "10:00 AM", "10:30 AM", "11:00 AM", "11:30 AM",
    "12:00 PM", "12:30 PM", "01:00 PM", "01:30 PM",
    "02:00 PM", "02:30 PM", "03:00 PM", "03:30 PM",
    "04:00 PM", "04:30 PM", "05:00 PM", "05:30 PM",
    
  ];

  @override
  Widget build(BuildContext context) {
    const Color themeColor = Color.fromARGB(255, 42, 197, 217);

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("When should the Order Pick?",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 15),

          
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) => _buildDateTile(index, themeColor),
            ),
          ),
          const SizedBox(height: 25),

          const Text("When should the Order Pick?",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),

          
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // Grid scrolls with the Sheet
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2.2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: timeSlots.length,
            itemBuilder: (context, index) => _buildTimeTile(timeSlots[index], themeColor),
          ),
          const SizedBox(height: 30),

          
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: themeColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                
                
Navigator.pop(context);

              },
              child: const Text("Proceed to Check out",
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildDateTile(int index, Color themeColor) {
    bool isSelected = selectedDateIndex == index;
    List<String> days = ["Sun", "Mon", "Tue", "Wed", "Thu"];
    return GestureDetector(
      onTap: () => setState(() => selectedDateIndex = index),
      child: Container(
        width: 70,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: isSelected ? themeColor : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(days[index], style: TextStyle(color: isSelected ? themeColor : Colors.black54)),
            Text("${11 + index}", 
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }

  
  Widget _buildTimeTile(String time, Color themeColor) {
    bool isSelected = selectedTime == time;
    return GestureDetector(
      onTap: () => setState(() => selectedTime = time),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? themeColor : Colors.white,
          border: Border.all(color: isSelected ? themeColor : Colors.grey.shade300),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(time, 
          style: TextStyle(
            fontSize: 12, 
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          )),
      ),
    );
  }
}