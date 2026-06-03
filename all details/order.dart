import 'package:flutter/material.dart';
import 'package:foodies/controller/buttons.dart';
import 'package:foodies/controller/getx.dart';
import 'package:get/get.dart';


class order extends StatefulWidget {
  const order({super.key});

  @override
  State<order> createState() => _orderState();
}


 final controller = Get.find<DataController>();

bool selected =false;
bool btn=false;



class _orderState extends State<order> {
  @override
  Widget build(BuildContext context) {
    final w=MediaQuery.of(context).size.width;
    return Scaffold(
         backgroundColor:Color.fromRGBO(204, 193, 192, 100), 
      body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               
                 Row(
                  children: [
                   back('/selected'),
                    SizedBox(width: 23,),
                   Text("Payment Confirmation",style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),), 
                  ],
                  ),
                   SizedBox(height: 15,),
                  SizedBox(
                    height: 130,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10,right: 10,top: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_on,color:  Color.fromRGBO(255,120,0,1),size: 25,),
                                  SizedBox(width: 8,),
                                  Text("pudukkottai okkur",style:TextStyle(fontSize: 18, fontWeight: FontWeight.w500))
                                ],
                              ),
                              SizedBox(height: 8,),
                                Row(
                                children: [
                                  Icon(Icons.watch,color:  Color.fromRGBO(255,120,0,1),size: 25,),
                                  SizedBox(width: 8,),
                                  Text("deliver in 28 mins",style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),)
                                ],
                              ),
                              SizedBox(height: 8,),
                                Row(
                                children: [
                                  Icon(Icons.label,color:  Color.fromRGBO(255,120,0,1),size: 25,),
                                  SizedBox(width: 8,),
                                Obx(()=>  Text(controller.name.value,style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
                                ),],
                              ),
                               ],
                                ),
                        ),
                              Positioned(
                              top: 10,
                              right: 5,
                              child: Obx(()=>Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image:DecorationImage(image: AssetImage(controller.pic.value),fit: BoxFit.fill,)),
                            
            
                                ),),
                              ),
                                
                          
                      ],
            
                      
                    ),
                  ),
                  SizedBox(height: 5,),
                  Center(
                    child: Text("Add cooking instructions (optional)",
                    style:TextStyle(
                      fontSize: 20,
                    )   ,)),
                    SizedBox(height: 5,),
                  Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left:10),
                child: Text("Offers",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Row(
                  children: [
                    Icon(Icons.discord),
                    Text(" Select a promo code",style: TextStyle(fontSize:w>370? 17:15),),
                    SizedBox(width:w>370?50:19),
                    TextButton(onPressed: (){},
                    child:Text("View Offers",style: TextStyle(fontSize:w>370? 18:16,color:Colors.red))),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text("Save ₹59.70 with code FOODYSPOT",style: TextStyle(fontSize: 15),),
              ),
               SizedBox(height: 10,),
             Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text("Please tip your valet",style: TextStyle(fontSize:20,fontWeight: FontWeight.bold),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20,right: 20),
                child: Text("Support your valet and make their day! 100% of your tip will be transferred to your valet.",
             style: TextStyle(fontSize: 17,fontWeight: FontWeight.w500),), ),
             SizedBox(height: 10,),
             Padding(
               padding: const EdgeInsets.only(left: 10,right: 10),
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                           
                  tips("images/Cool Drink.png",20),
                   tips("images/Muffin.png",30),
                    tips("images/Donut.png",40),
                    tips("images/Gift Icon.png",80),
                           
                ],
               ),
             ),
              SizedBox(height: 10,),
              Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
             SizedBox(height: 10,),
            Obx(()=> buildRow('Item Total', controller.amt.value,btn)),
             buildRow('Delivery Fee', '₹25.00',btn),
             buildRow('GST', '₹12.00',btn),
             buildRow('Donation', 'Add ₹3',true),
            Obx(()=> buildRow('Grand Total', controller.total.value,btn)),
               SizedBox(height: 10,),
              Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
               SizedBox(height: 10,),
              Row(
                children: [
                  Checkbox(
                    value: selected,
                    onChanged: (bool? value) {
                   setState(() {
                     selected = value!;
                        });
                 },
                activeColor:  Color.fromRGBO(255,120,0,1),
                 checkColor: Colors.white, 
                 ),

                  Text("This order is related to any emergency",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500
                  ),)
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5,left: 25,right:11,bottom: 10),
                child: Text("This order will be prepared and delivered on priority. It will be a contactless delivery. #RestaurantsAgainstCOVID Treat this as an ambulance and please don’t misuse it.",
                style: TextStyle(fontSize: 16),textAlign: TextAlign.start,),
              ),
               Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
               SizedBox(height: 10,),
             buildRow("Delivery instructions","Change",true),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text("Hand me the Order",style: TextStyle(fontSize: 16),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text("Add voice directions",style: TextStyle(fontSize: 16),),
              ),
              
               SizedBox(height: 10,),
               Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
                SizedBox(height: 10,),
               buildRow("Your details","Change",true),
                Padding(
                padding: const EdgeInsets.only(left: 30,top: 5),
                child: Text("Sheik, 9109109109",style: TextStyle(fontSize: 16),),
              ),
                
                 SizedBox(height: 10,),
                Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
                 SizedBox(height: 10,),
              buildRow("Order for someone else","Add",true),
                SizedBox(height: 5,),
                Padding(
                padding: const EdgeInsets.only(left: 30,),
                child:Text("Send personalized message and e-card",style: TextStyle(fontSize: 14),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30,),
                child: Text("Climate conscious delivery",style: TextStyle(fontSize: 16),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30,),
                child:  Text("We fund environmental projects to offset the carbon footprint of our deliveries.",
                style: TextStyle(fontSize: 16),),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20,),
                 child:TextButton(onPressed: (){},
                  child: Text("know more",style:TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.red)),)
                
                ),
             
               Padding(
                 padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                 child: Text("Orders once placed cannot be cancelled and are non-refundable.",
                 style: TextStyle(
                  fontSize: 16

                 ),),
               ),
                SizedBox(height: 40,),
               ],
            ),
          ),
        ),
      ),
      
      bottomNavigationBar:Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          
                  children: [

                    SizedBox(
                      width: 110,
                      child: ElevatedButton(
                        onPressed:(){},
                         style: ElevatedButton.styleFrom(
                           foregroundColor: Colors.white,
                           shadowColor: Colors.black,
                           elevation: 25,
                         ),
                      child: Image(image: AssetImage("images/payment/Amex.png"))
                      ),
                    ),
                      ElevatedButton(
                         onPressed: () => showOrderConfirmedPopup(context),
                         style: ElevatedButton.styleFrom(
                           backgroundColor:  Color.fromRGBO(255,120,0,1),
                           foregroundColor: Colors.white,
                           shadowColor: Colors.black,
                           elevation: 25,
                         ),
                      child: Text("${controller.amt.value} Place Order",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),)),
                       
                  ],
                 ),
      )
 );
}

  Container tips(pic,amt) => Container(
    height: 50,
    width: 70,
    decoration: BoxDecoration(
      border: Border.all(
        width: 1.5,
        color: Colors.black
      )
    ),
    child: Padding(
      padding: const EdgeInsets.only(left: 5,right: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image(image: AssetImage(pic),fit: BoxFit.fitHeight,),
          Text("₹$amt",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
          
        ],
      ),
    ),
  );
}




  void showOrderConfirmedPopup(BuildContext context) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          
          Positioned.fill(
            child: Container(color: Colors.black54),
          ),
          
          Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: 300,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    
                    Image(image: AssetImage("images/success.png")),
                    SizedBox(height: 10,),
                    
                    Text("ORDER CONFIRMED",style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),), 
                    SizedBox(height: 10,),
                   Text("your order is confirmed delivery within  35 mins.Thank You ",style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),), 
                    SizedBox(height: 10,),
                  ElevatedButton(onPressed: (){
                      overlayEntry.remove();
                      Get.toNamed('/start');

                    
                  },
                  
                  
                 
                   style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromRGBO(255,120,0,1),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    
                    
                    ),
                  ),
                   child: Text("Okay ",style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),
                  
                  )
                    
                  ],
                ),
               
              ),
            ),
          ),
        ],
      ),
    );

    overlay.insert(overlayEntry);
}