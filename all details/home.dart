
import 'package:flutter/material.dart';
import 'package:foodies/controller/getx.dart';
import 'package:foodies/screens/search.dart';
import 'package:get/get.dart';


class home extends StatefulWidget {
  const home({super.key});

   

  @override
  State<home> createState() => _homeState();
}


final control=Get.put(DataController());


class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    final h= MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
         children: [
           Container(
             height:2950,
             width: double.infinity,
             color:Color.fromRGBO(204, 193, 192, 100),
             
             child:Stack(
           children: [ 
             Container(
           height: h*0.4,
           width: double.infinity,
           decoration: BoxDecoration(
           image:DecorationImage(
             image: AssetImage("images/homepgtop.png"),
             fit: BoxFit.fill,
           ),),
         child: Stack(
           children: [
             Positioned(
               top: h*0.1,
               left: 20,
               child: Text("Your Location",style: TextStyle(
                 fontSize: 25,
                 color: Colors.white,
               ),)),
                    Positioned(
               top: h*0.15,
               left: 20,
               child: Icon(Icons.location_on,size: 25,color: Colors.white,),),
             Positioned(
               top:h*0.15,
               left: 50,
               child: Text("Pudukkottai",style: TextStyle(
                 fontSize: 20,
                 color: Colors.white,
               ),)),
             Positioned(
               top:h*0.19,
               left: 20,
               child: SizedBox(
                 height:100,
                 width: 300,
                 child: Text("Provide the best food for you",style: TextStyle(
                   fontSize: 32,
                   fontWeight: FontWeight.bold,
                   color: Colors.white,
                 )),
               )),
             Positioned(
               top: 90,
               right: 80,
               child: CircleAvatar(
                 backgroundColor: Colors.white,
                 radius: 25,
                 child: CircleAvatar(
                   radius: 21,
                   backgroundColor:Color.fromRGBO(255,120,0,1),
                   
                   child: IconButton(onPressed: (){
      
                     Get.to(search());
      
      
                   },
                   icon: Icon(Icons.search,size: 28,color: Colors.white,fontWeight:FontWeight.bold,),
                 )),
               ),
             ),
             Positioned(
               top: 90,
               right: 20,
                child: CircleAvatar(
                 backgroundColor: Colors.white,
                 radius: 25,
                 child: CircleAvatar(
                   radius: 21,
                   backgroundColor:Color.fromRGBO(255,120,0,1),
                   
                   child: IconButton(onPressed: (){
      
                   }, 
                   icon: Icon(Icons.notifications_none,size: 28,color: Colors.white,fontWeight:FontWeight.bold,),
                 )),
               ),
             ),
           ],
         ),
         ),
        
         
      
      
      
      
      
         Positioned(
           top:h*0.33,
           left: 0,
           right: 0,
           child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
               
               color: Color.fromRGBO(204, 193, 192, 100),
               borderRadius: BorderRadius.only(topLeft: Radius.circular(60),topRight: Radius.circular(60))
             ),
             child: Column(
               children: [
                 SizedBox(height: 25,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceAround,
                   children: [
                     Text("Find by category",style: TextStyle(
                       fontSize: 20,
                       color: Colors.black,
                       fontWeight: FontWeight.bold
                     ),),
                     SizedBox(width: 50,),
                    TextButton(onPressed:(){},
                    child:  Text("See All",style: TextStyle(
                       fontSize: 20,
                       color:Color.fromRGBO(255,120,0,1),
                       fontWeight: FontWeight.bold,
                     ),),
                    
                    )
                   ],
                 ),
                SizedBox(height: 15,),
               
                SingleChildScrollView(
                 scrollDirection: Axis.horizontal,
                 
                 child: Padding(
                   padding: const EdgeInsets.only(left: 8,right: 8),
                   child: Container(
                     height: 150,
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(15),
                         color:Color.fromRGBO(204, 193, 192, 100),
                         border: Border.all(
                 
                            color:Color.fromRGBO(0, 0, 0,0.3),
                            width: 2,
                            ),
                          boxShadow:[
                           BoxShadow( 
                             blurStyle: BlurStyle.solid,
                             spreadRadius:4,
                             offset: Offset.fromDirection(3,5),
                             color:Color.fromRGBO(0, 0, 0,0.3)
                              ),
                           ],
                           ),
                   
                           child: Row(
                             
                             children:[
                               SizedBox(width: 20,),
                               categorylist("Burger","images/categories/c1.png"),
                               SizedBox(width: 15,),
                               categorylist("Dosai","images/categories/c2.png"),
                               SizedBox(width: 15,),
                               categorylist("Sandwich","images/categories/c3.png"),
                               SizedBox(width: 20,),
                               categorylist("Idly","images/categories/c4.png"),
                               SizedBox(width: 15,),
                               categorylist("Parotta","images/categories/c5.png"),
                               SizedBox(width: 15,),
                               categorylist("Nuggets","images/categories/c6.png"),
                               SizedBox(width: 15,),
                               categorylist("Drinks","images/categories/c7.png"),
                                SizedBox(width: 15,),
                               categorylist("Briyani","images/categories/c8.png"),
                               SizedBox(width: 20,),
                               
                             
                             ],
                           ),
                           ),
                 ),
               ),
               SizedBox(height: 20,),
               Column(
                 children: [
               
                                 hotellist("Anjappar chetinadu","images/hotels/h2.png",("10-25"),0.5,4.0),
                                 SizedBox(height: 10,),
                                 hotellist("Saravana Bhavan","images/hotels/h3.png",("10-15"),0.3,3.9),
                                 SizedBox(height: 10,),
                                 hotellist("Real Arabian","images/hotels/h4.png",("10-20"),0.4,3.9),
                                 SizedBox(height: 10,),
                                 hotellist(" Zaitoon","images/hotels/h5.png",("8-15"),0.2,4.1),
                                 SizedBox(height: 10,),
                                 hotellist("KFC","images/hotels/h6.png",("15-30"),0.4,4.0),
                                 SizedBox(height: 10,),
                                 hotellist("Ammikal","images/hotels/h7.png",("13-25"),0.6,4.2),
                                 SizedBox(height: 10,),
                                 hotellist("Parveen","images/hotels/h8.png",("12-20"),0.3,3.9),
                                 SizedBox(height: 10,),
                                 hotellist("thoppi vazpa","images/hotels/h9.png",("10-30"),0.7,4.0),
                                 SizedBox(height:20,),
                                 ],
                 
               
               )
               
             ],
             ),
            
           ),
       ),
          
       ],
             
       ),
              
            ),
      
            SizedBox(height: 30,)
           ],
        ),
      ),
    


      
 );
}

}


  
Container categorylist(name,pic) {
    return Container(
                                height: 120,
                                width: 100,
                                decoration: BoxDecoration(
                                   color: Color.fromRGBO(255,120,0,1),
                                  borderRadius:BorderRadius.circular(20),
                                ),
                                child: Column(
                                  children: [
                                    
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Container(
                                        height: 86,
                                        width: 90,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
              
                                          borderRadius: BorderRadius.circular(20),
                                          image: DecorationImage(image: AssetImage(pic),fit: BoxFit.fill)
                                        ),
                                      ),
                                    ),
                                    Text(name,style:TextStyle(
                                      fontSize:17,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),),
                                    SizedBox(height: 5,)
                                  ],
                                ),
                               
                              );
  }





GestureDetector hotellist(name,pic, time,dis,rating) {
    return GestureDetector(
      onTap: () {

        control.hname.value=name;

        Get.toNamed('/dish');



      },

      child: Column(
                      children: [
                                      Container(
                                        height: 203,
                                        width: 400,
                                        decoration: BoxDecoration(
                                          color: Colors.black,
                                           image: DecorationImage(image: AssetImage(pic),fit: BoxFit.fill),
                                           borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15)),
                                        ),
                                      ),
                                      Container(
                                        height: 70,
                                        width: 400,
                                        color:Color.fromRGBO(234, 231, 231, 1),
                                        child: Stack(
                                          children: [
                                            Positioned(
                                              left: 10,
                                              child: Text(name,style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 25,
                                              ),)),
                                             Positioned(
                                              bottom:5,
                                              left: 10,
                                              child:Icon(Icons.timer_sharp,size: 25,fontWeight: FontWeight.bold  ,color:Color.fromRGBO(73,71,71, 1) ,)
                                              ),
                                            Positioned(
                                              bottom:5,
                                              left: 40,
                                              child: Text("$time min",style:TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 18,
                                              ),)
                                              ),
                                             Positioned(
                                              bottom:5,
                                              left: 130,
                                              child:Icon(Icons.delivery_dining,size:25,fontWeight: FontWeight.bold,color:Color.fromRGBO(73, 71, 71, 1) ,)
                                              ),
                                            Positioned(
                                              bottom:5,
                                              left: 165,
                                              child: Text("$dis miles",style:TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 18,
                                              ),)),
                                              Positioned(
                                              top: 25,
                                              right: 43,
                                              child: Text("$rating",style:TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                              ),),
                                            ),
                                            Positioned(
                                              top: 23,
                                              right: 13,
                                              child: Icon(Icons.star,color: Colors.yellow,fontWeight: FontWeight.bold,size: 25,)
                                            ),
                                          ],
                                        ),
                                      ),
                                     
                                      SizedBox(height: 15,)
                                    ],
                                  
                                 
                                ),
    );
  }



