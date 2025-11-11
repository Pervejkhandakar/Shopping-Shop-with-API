 import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
 import 'package:http/http.dart' as http;

void main(){
  runApp(MyApp());

 }

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
       title: "APICALL",
       home: Fristpage(),
       debugShowCheckedModeBanner: false,
     );
  }
}

class Fristpage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return FristpageUI();
  }
}

class FristpageUI extends State<Fristpage>{
  List products = [];
  Future getProducts() async {
    var url = "https://fakestoreapi.com/products";
    var response = await http.get(Uri.parse(url));
    var jsonData = jsonDecode(response.body);
    setState(() {
      products = jsonData;
    });
  }
  @override
  void initState() {
    super.initState();
    getProducts();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API DATA SHOW"),
      centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: products.isEmpty
        ?Center(child: CircularProgressIndicator(),)
          :ListView.builder(
        itemCount: products.length,
          itemBuilder: (context, index){
            return Card(
              child:ListTile(
                leading: Image.network(products[index]["image"]),
                title: Text(products[index]["title"]),
                 onTap: (){
                  Navigator.push(context,
                      MaterialPageRoute(
                          builder: (context)=>proudect(
                            title: products[index]["title"],
                            image: products[index]["image"],
                            price: products[index]["price"].toString(),
                            category:products[index]["category"],
                            description: products[index]["description"],
                          )

                      )
                  );
                 },
              )
            );
          }
      )
    );
  }
}

class proudect extends StatelessWidget{
  
  final String title;
  final String image;
  final String price;
  final String category;
  final String description;
  
  proudect({
    required this.title,
    required this.image,
    required this.price,
    required this.category,
    required this.description,
});
  
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(title: Text(title),),

       body: SingleChildScrollView(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [
             Image.network(
               image,
               height: 100,
               width: 100,
             ),
             SizedBox(height: 10),
             Text(
               "Price: \$${price}",
               style: TextStyle(
                 fontSize: 18,
                 fontWeight: FontWeight.bold,
                 color: Colors.green,
               ),
             ),
             Text(category,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
             SizedBox(height: 20,),

             Text(description),
             SizedBox(height: 20,),
             ElevatedButton(onPressed: (){}, child: Text("Bay Now"))
             
           ],
         ),
       ),

     );
  }

}