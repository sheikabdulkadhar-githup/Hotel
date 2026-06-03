import 'package:flutter/material.dart';
import 'package:foodies/controller/buttons.dart';
import 'package:foodies/controller/getx.dart';
import 'package:getwidget/getwidget.dart';
import 'package:get/get.dart';


class dish extends StatefulWidget {
  const dish({super.key});

  @override
  State<dish> createState() => _dishState();
}

final controller = Get.put(DataController());





Set<int> selected={2};

class _dishState extends State<dish> {
  @override
  Widget build(BuildContext context) {
    final w=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor:Color.fromRGBO(204, 193, 192, 100), 

      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text("${controller.hname}",
                    style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                                  ),
                                 ),
                ),
            
               back('/start'),
               SizedBox(width: 40,),
        
                SizedBox(height: 10,),
        
                Text("Eat Healthy",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),),
        
              Text("pudukkottai tamilnadu",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 20,
              ),),
        
              SizedBox(height: 10,),
        
        
              Center(
                child: SegmentedButton(
                    emptySelectionAllowed: false,
                    segments: [
                      ButtonSegment(value: 1, label: Text('DELIVERY',style: TextStyle(fontSize: w>400?19:15),)),
                      ButtonSegment(value: 2, label: Text('DINNING',style: TextStyle(fontSize: w>400?19:15),)),
                      ButtonSegment(value: 3, label: Text('REVIEWS',style: TextStyle(fontSize: w>400?19:15)),)
                      ],
                      style: SegmentedButton.styleFrom(
                        selectedBackgroundColor: Colors.black,
                        selectedForegroundColor: Colors.white,
                        backgroundColor: Color.fromRGBO(240, 235, 235, 100),
                        foregroundColor: Color.fromARGB(255, 69, 68, 68),
                        padding: EdgeInsets.all(8),
                        
                      ),
                     selected:selected,
                     onSelectionChanged: (newSelection) {
                       setState(() {
                        selected = newSelection;
                       
                            });
                          },
                           ),
              ),
        
            SizedBox(height: 20,),
        
        
              Container(
              height: 60,
              width: 385,
              decoration: BoxDecoration(
                color: Color.fromRGBO(240, 235, 235, 100),
                borderRadius:BorderRadius.circular(20), 
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.delivery_dining,color: Colors.black,fontWeight: FontWeight.bold,size: 32,),
                  SizedBox(width: 20,),
                  Text('₹25 distance charge',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.black
                  ),)
                ],
              ),
            ),
        
            SizedBox(height: 20,),
        
        
            Row(
              children: [
                  GFToggle(
               onChanged: (val){},
               value: true,
               type: GFToggleType.square,
               
               enabledThumbColor: Color.fromRGBO(255,120,0,1),
               enabledTrackColor: Colors.white,
               
                ),
                Text("Veg",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),),
                SizedBox(width:10,),
            
                GFToggle(
               onChanged: (val){},
               value: true,
               type: GFToggleType.square,
               enabledThumbColor: Color.fromRGBO(255,120,0,1),
               enabledTrackColor: Colors.white,
               
              
               ),
            
                Text("Non-Veg",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black
                ),),
                SizedBox(width: 10,),
            
              
                 SizedBox(
                  height: 40,
                  width: w>400?170:115,
                  child: SearchBar(
                      onTap: ()=>(),
                      onSubmitted: (value) => (),
                      onTapOutside: (event) => (),
                      hintText: "Search",
                      elevation: WidgetStatePropertyAll(10),
                  
                      shadowColor: WidgetStatePropertyAll(Colors.black),
                      leading: Icon(Icons.search,color: const Color.fromARGB(255, 63, 63, 63),fontWeight: FontWeight.bold,size: 32,),
                      hintStyle: WidgetStatePropertyAll( TextStyle(fontSize: 25,fontWeight: FontWeight.bold )),
                    ),
                  
                 ),
              
              ],
            ),
            SizedBox(height: 20),
        
            Divider(
              thickness: 3,
              indent: 2,
              endIndent: 3,
              color: const Color.fromARGB(255, 84, 80, 80),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20,top: 20,bottom: 20),
              child: Text("All Items",style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              
              ),),
            ),
            Column(
              children: [
            
                           dish("Noodles",250,4.2,"images/orderlist/pic4.png"),
                          SizedBox(height: 30,),
                          dish("Burger",160,3.8,"images/orderlist/pic1.png"),
                          SizedBox(height: 30,),
                          dish("Pasta",230,3.5,"images/orderlist/pic6.png"),
                          SizedBox(height: 30,),
                          dish("Sandwich",180,3.9,"images/orderlist/pic2.png"),
                          SizedBox(height: 30,),
                          dish("Pizza",350,4.3,"images/orderlist/pic5.png"),
                          SizedBox(height: 30,),
                          dish("Shawarma",190,3.8,"images/orderlist/pic3.png"),
                          SizedBox(height: 40,),
            
              ],
            )
        
           ],
            ),
            ),
        ),
      ),

      




    );

  }


 GestureDetector dish(String name,int amt,double rat,String pic) {
    return GestureDetector(
      onTap: () {
        controller.price(amt);
         controller.updateData(name,amt,pic);

        Get.toNamed('/selected',);
      },
      child: Container(
                height:160,
                width: 385,
                decoration: BoxDecoration(
      
                  border: BoxBorder.all(
                    color: const Color.fromARGB(255, 183, 178, 178),
                    width: 3,
                  ),
              
                 
                ),
                child:Stack(
                  children:[ 
                    Padding(
                    padding: const EdgeInsets.only(left: 8,right: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    
                    
                        Text(name,style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                          ),),
                  
                        Text("₹$amt",style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16),),
                  
                      Row(
                        children: [
                          Text(  "$rat" ,style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),),
                        IconButton(
                          onPressed: (){},
                          icon: Icon(Icons.star,
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                          size: 18,)),
                           Container(
                          height: 19,
                          width: 70,
                         decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 223, 127, 120),
                          borderRadius: BorderRadius.circular(50)
                  
                         ),
                          
                          child: Text("Must try",style: TextStyle(
                            fontSize: 15,
                            color: const Color.fromARGB(255, 211, 37, 24)
                          ),
                          textAlign: TextAlign.center,),
                        ),
                        ],
                      ),
                      SizedBox(
                        
                           height: 35,
                           width:250,
                        
                          child: Text("Hygienic and Organic preferred to make foods... read more",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            height: 1.3,
                                            
                          ),),
                        ),
                        ],
                    ),
                  ),
                  Positioned(
                        top: 13,
      
                        right: 8,
                        child: Container(
                          height: 110,
                          width: 110,
                          decoration: BoxDecoration(
                        
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(image: AssetImage(pic),fit: BoxFit.fill)
                        
                          ),
                        ),
                      ),
      
                       Positioned(
                        bottom: 14,
                        right: 16,
                        child: Container(
                          height: 40,
                          width: 90,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: const Color.fromARGB(255, 225, 155, 155)
                          ),
      
                          child: TextButton(
                             onPressed: () {
                             final item =CartItem(name: name,amt:amt,pic: pic );
                             Get.find<DataController>().addItem(item);
                             
                             if(item.name.isNotEmpty){ 
                              popup(name);
                           
                             }


                             
  },
                          child: Text('ADD +',style: TextStyle(
                                  color: const Color.fromARGB(255, 253, 17, 1),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,),
                          ),
                          )),
                          ],
                ),
      ),
    );
 }


}







































