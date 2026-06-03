import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/getx.dart';


class cart extends StatefulWidget {
  const cart({super.key});

  @override
  State<cart> createState() => _cartState();
}

final control = Get.put(DataController());

List carts =control.cartItems;


class _cartState extends State<cart> {
  @override
  Widget build(BuildContext context) {
    
    final ht= MediaQuery.of(context).size.height;
    return Scaffold(
     backgroundColor:Color.fromRGBO(204, 193, 192, 100), 

     body: SafeArea(
       child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              h(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                SizedBox(width: 50,),
                 
                  Text("My Cart",style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 32
                  ),),
                
                  CircleAvatar(
                  backgroundColor: Colors.white,
                  radius:23,
                  child: CircleAvatar(
                    backgroundColor: Color.fromRGBO(255,120,0,1),
                    radius:20,
                    child: 
                       Icon(Icons.more_horiz,size: 32,fontWeight: FontWeight.bold,color: Colors.white,)),
                      
                ),],
              ),
              h(20),
               Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start,
         children: [
          Text("Delivery Location", style: TextStyle(color: const Color.fromARGB(255, 104, 103, 103),fontSize:18),),
          Text("Home", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ]),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            side: BorderSide(
              color: Color.fromRGBO(255,120,0,1),
              width: 2,
            )
            
          ),
          child: Text("Change Location", style: TextStyle(color: Colors.orange,fontSize: 16)),
        ),
      ],
    ),
    h(ht>799? 40:ht>700?30:10),
    Container(
      height: 60,
      width: 350,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.circular(50),
     ),
      child: Row(
        children: [
           Expanded(
             child: Padding(
               padding: const EdgeInsets.only(left: 15,top: 8,bottom:10),
               child: TextField(
                decoration: InputDecoration(
                  hintText: "Promo Code..",
                  prefixIcon: Icon(Icons.local_offer, color:Color.fromRGBO(255,120,0,1),),
                 
                ),
              ),
             ),
           ),
            Padding(
             padding: const EdgeInsets.only(left: 5,right: 20,top: 10,bottom: 10),
             child: ElevatedButton(
                       onPressed: () {},
                       style: ElevatedButton.styleFrom(backgroundColor:Color.fromRGBO(255,120,0,1),),
                       child: Text("Apply",style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.white
                       ),),
                     ),
           ),
           ],
   ) ),
   h(20),
 Obx(() {
        if (control.cartItems.isEmpty) {
          return Center(child: Text('🛒 Cart is empty',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),));
        }
        return items(carts);
 }
 ),
 h(20),

   

ElevatedButton(
                onPressed: () {
                
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:  Color.fromRGBO(255,120,0,1) ,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Order Now", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold  ,color: Colors.white)),
                 ),
                 h(50)
            ]),
            ),
     ),
    );
              
  }

  Expanded items(List carts) {
    final w=MediaQuery.of(context).size.width;
    return Expanded(
    child: ListView.builder(
       itemCount: carts.length,
       
           
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: w>380?20:10,left: w>380?10:5,right: w>380?10:5),
                child: Container(
                          
                  height: 110,
                  width: w*0.5,
                  decoration:BoxDecoration(
                    color: const Color.fromARGB(255, 218, 216, 216),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child:Row(
                    children: [
                     Checkbox(
                    value:false,
                    onChanged: (bool? value) {
                   setState(() {
                     true ;
                        });
                 },
                activeColor:  Color.fromRGBO(255,120,0,1),
                 checkColor: Colors.white, 
                 ),

                     Image(image: AssetImage(carts[index].pic),height: 80,width: 80),
                      SizedBox(width: 20,),
                      Column(
                      children: [
                        h(15),
                
                        Text(carts[index].name,style: TextStyle(
                          fontSize: 20,fontWeight: FontWeight.w500
                        ),),
                        h(15),
                      
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: 10,
                              child: IconButton(onPressed: (){
                                final item =CartItem(name: "${carts[index].name}",amt:carts[index].amt,pic: "${carts[index].pic}" );
                                 Get.find<DataController>().remove(item);
                              },icon:Icon(Icons.remove,size:25,)),
                            ),
                            SizedBox(width: 25,),

                            Text("${carts[index].amt}",style: TextStyle(
                             fontSize: 20,fontWeight: FontWeight.w500
                            ),),

                             SizedBox(
                              width:5 ,
                              child: IconButton( 
                                onPressed: () {
                                 final item =CartItem(name: "${carts[index].name}",amt:carts[index].amt,pic: "${carts[index].pic}" );
                                 Get.find<DataController>().remove(item);
                             
                            },
                                 icon:Icon(Icons.add,size:25,)),
                            ),
                            
                            
                          ]),
                          
                          ]),
                          SizedBox(width:w>400? w*0.09: w*0.05),
                         SizedBox(width: 5,
                           child: IconButton(onPressed: (){
                            setState(() {
                               control.removeItem(carts[index].name);
                              

                            });
                            
                           }, icon:  Icon(Icons.delete,size: 30,),),
                         )
                      ]),
                     
                    ),
                    
              );
                
                  }
                  ),
  );
  }
    SizedBox h(double n) => SizedBox(height: n);
}

