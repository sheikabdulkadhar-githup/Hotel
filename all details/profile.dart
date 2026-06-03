import 'package:flutter/material.dart';
import 'package:foodies/screens/login.dart';
import 'package:get/get.dart';


class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}




class _profileState extends State<profile> {
  @override
  Widget build(BuildContext context) {
   final w = MediaQuery.of(context).size.width;
    return   Scaffold(
      backgroundColor:Color.fromRGBO(204, 193, 192, 100), 

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20,),
            
                Center(child: Text("Profile setting", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                SizedBox(height: 20,),
                 Stack(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("images/profile.png"), 
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.camera_alt, size: 18),
                  ),
                ),
              ],
            ),
            SizedBox(height: 15,),
            Text(email.text, style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            SizedBox(height: 10,), 
            Card(
              
                  elevation: 25,
                  color:Color.fromRGBO(255, 255, 255, 1), 
                  shadowColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                  child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
               
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text("My Orders", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                     TextButton(onPressed: (){}, child:Text("See All", 
                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Color.fromRGBO(255,120,0,100),))),
               ],
                ),
                
                 Divider(height: 30,color: Colors.black,),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Order ID: 888333777"),
                    Container(
                      height: 25,
                      width: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Color.fromRGBO(255,120,0,100),
                        
                      ),
                      child: Center(child: Text("In Delivery", style: TextStyle(color:Colors.white )))
                    )
                      ],
                ),
                SizedBox(height: 8),
                Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image(image: AssetImage("images/orderlist/pic1.png"),height: 80,width: 80,),
                    SizedBox(
                      width: w>400?50:30,
                    ),
                            
                     SizedBox(
                      height: 50,
                      width: 160,
                      
                      child: Text("Burger With Crispy Chicken ₹720.00", style: TextStyle(color: const Color.fromARGB(255, 88, 88, 88),fontSize: 18),textAlign: TextAlign.justify,)),
                               ],
                ),
              ],
            ),
             ),
            ),
                    SizedBox(height: 20,),
                    Divider(
            thickness: 3,
                    ),
                    SizedBox(height: 15,),
            
                    Align(
                      alignment: AlignmentGeometry.centerLeft,
                      child: Text("Profile", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                      SizedBox(height: 5,),
            
             details(Icons.person, "Personal Data"),
             details(Icons.settings, "Settings"),
             details(Icons.credit_card, "Extra Card"),
              SizedBox(height: 20),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                
                child: Text("Support", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            
              
             details(Icons.help_center, "Help Center"),
             details(Icons.delete_forever, "Request Account Deletion"),
             details(Icons.info, "About"),
              SizedBox(height: 30),

              SizedBox(
                height: 50,
                width: 200,
                child: OutlinedButton(onPressed: (){
                  Get.toNamed('/login');
                }, 
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: Color.fromRGBO(255,255,255,100),
                    width: 2,
                  )
                ),
                child: Text("Sign Out", style: TextStyle(fontSize: 22,color: Colors.redAccent)),),
              ),

              SizedBox(
                height: 50,
              )
            ],
            ),
          ),
        )),
    
   );
   
  }
}


 Widget details(IconData icon, String label) {
    return ListTile(
      leading:CircleAvatar(
        backgroundColor: Color.fromRGBO(255,255,255,100),
        radius: 25,
        child:  Icon(icon, color:  Color.fromRGBO(255,120,0,1),fontWeight: FontWeight.bold,size: 30,),
      ),
      title: Text(label,style: TextStyle(fontSize: 22,fontWeight: FontWeight.w500),),
      trailing: Icon(Icons.arrow_forward_ios, size: 20),
      onTap: () {},
      minVerticalPadding: 25,
    );
  }



