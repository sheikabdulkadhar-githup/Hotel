import 'package:flutter/material.dart';
import 'package:foodies/controller/getx.dart';
import 'package:get/get.dart';
import '../controller/buttons.dart';




class select extends StatefulWidget {
  const select({super.key});

  @override
  State<select> createState() => _selectState();
}

final  lt= TextStyle(fontSize: 22, fontWeight: FontWeight.bold);
final TextStyle bold = TextStyle(fontSize: 16,fontWeight: FontWeight.w500);

 final controller = Get.find<DataController>();
bool btn= false;


class _selectState extends State<select> {
  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    return Scaffold(
       backgroundColor:Color.fromRGBO(204, 193, 192, 100), 


      body: SafeArea(
        child:Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
              children: [
               back('/dish'),
                SizedBox(width: 80,),
              Text("payment",style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),), 
              ],
              ),
               SizedBox(height:h>900?50:h>800?15:h>700?10:10),
            
                Text("You deserve better meal",
                style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),) ,
                SizedBox(height: 10,),
                SizedBox(
                  height:85 ,
                  width:80 ,
                   
                
                  child: Obx(()=>Image(image:AssetImage(controller.pic.value),fit: BoxFit.fill,)),
                ),
              SizedBox(height:h>800?20:5),
              Text("Details Transaction",style:TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
             Obx(()=>buildRow(controller.name.value, controller.amt.value,btn),) ,   
             buildRow('Delivery', '₹25.00',btn),
             buildRow('GST 5%', '₹12.00',btn),
             
             Obx(()=>buildRow('Total Price', "₹${controller.total.value}",btn)),
             SizedBox(height:h>800?20:5),
              Divider(thickness: 2,color: Color.fromRGBO(237,237, 237, 100),),
            SizedBox(height:h>799?20:5),
              Text('Delivery Information', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
             buildRow('Name', 'Sheik',btn),
             buildRow('Phone No.', '+91 3245789612',btn),
             buildRow('Address', 'Okkur',btn),
             buildRow('House No.', '1/141 Morai City',btn),
             buildRow('City', 'Pudukkottai',btn),
              SizedBox(height:h>800?70:h>750?25:10),
              Center(
                child: ElevatedButton(
                  onPressed: (){
            
                    Get.toNamed('/order');
                  },
                 
                 style:ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(255,120,0,1),
                  shadowColor: Colors.black,
                  elevation: 10,
                  ),
                
                  child:Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Text("Checkout Now",
                                   style: TextStyle(fontSize: 25,
                                   fontWeight: FontWeight.bold,
                                   color: Colors.white)),
                  )
                 
                 )
                 
                 ),
                
              ],
            ),
          ) ),
      ),

    );
  }

  

}