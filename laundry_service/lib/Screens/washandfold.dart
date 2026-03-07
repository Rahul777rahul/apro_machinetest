
import 'package:flutter/material.dart';
import 'package:laundry_service/Screens/cart.dart';

class AddCart extends StatefulWidget {
  const AddCart({super.key});

  @override
  State<AddCart> createState() => _AddCartState();
}

class _AddCartState extends State<AddCart> {
  
  int get totalItems {
  int total = 0;
  for (var item in items) {
    total += item['count'] as int;
  }
  return total;
}

int get totalPrice {
  int total = 0;
  for (var item in items) {
    total += (item['count'] as int) * (item['price'] as int);
  }
  return total;
}
  
  final List<Map<String, dynamic>> items = [
    {"name": "Shirt", "price": 40, "count": 0},
    {"name": "T-Shirt", "price": 40, "count": 0},
    {"name": "Blouse", "price": 40, "count": 0},
    {"name": "Sweatshirt / Hoodie", "price": 40, "count": 0},
    {"name": "Vest / Tank top", "price": 40, "count": 0},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          
          elevation: 0,
          backgroundColor: Colors.white,
          
          title:  Text("Wash & Fold", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor:  Color.fromARGB(255, 210, 168, 110),
            indicatorWeight: 3,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: [
              buildTab("Top", "0 items"),
              buildTab("Bottoms", "0 items"),
              buildTab("Undergarments", "0 items"),
              buildTab("Formals", "0 items"),
            ],
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: TabBarView(
                children: [
                  _buildItemList(),
                  Center(child: Text("Bottoms Page")),
                  Center(child: Text("Undergarments Page")),
                  Center(child: Text("Formals Page")),
                ],
              ),
            ),
            buildBottomCartBar(),
          ],
        ),
      ),
    );
  }

 
  Widget buildTab(String label, String sub) {
    return Tab(
      height: 60,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style:  TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(sub, style:  TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildItemList() {
    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) =>Divider(height: 30),
      itemBuilder: (context, index) {
        final item = items[index];
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                Text("₹${item['price']}/piece", style: TextStyle(color: Colors.grey)),
              ],
            ),
            _buildAddButton(index),
          ],
        );
      },
    );
  }
  Widget _buildAddButton(int index) {
  int count = items[index]['count'];
  Color themeColor = const Color.fromARGB(255, 210, 168, 110);

  return Container(
    height: 32, 
    width: 90,  
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: themeColor.withOpacity(0.5)),
    ),
    child: count == 0
        ? InkWell(
            onTap: () => setState(() => items[index]['count']++),
            borderRadius: BorderRadius.circular(20),
            child: Center(
              child: Text("Add", 
                style: TextStyle(color: themeColor, fontWeight: FontWeight.bold)
              ),
            ),
          )
        : Row(
            children: [
              
              Expanded(
                child: InkWell(
                  onTap: () {
                    if (items[index]['count'] > 0) {
                      setState(() => items[index]['count']--);
                    }
                  },
                  child: Icon(Icons.remove, size: 16, color: themeColor),
                ),
              ),
              
              Text(
                "$count",
                style: TextStyle(
                  color: themeColor, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 14
                ),
              ),
              
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => items[index]['count']++),
                  child: Icon(Icons.add, size: 16, color: themeColor),
                ),
              ),
            ],
          ),
  );
}
  Widget buildBottomCartBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
  mainAxisSize: MainAxisSize.min,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text("$totalItems items",
        style: TextStyle(color: Colors.grey)),
    Text(
      "Total ₹ $totalPrice",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color.fromARGB(255, 210, 168, 110),
      ),
    ),
  ],
),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart(items: items)));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:   Color.fromARGB(255, 210, 168, 110),
              minimumSize:  Size(170, 50),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child:  Text("Go to cart", style: TextStyle(color: Colors.white, fontSize: 16)),
          )
        ],
      ),
    );
  }
}