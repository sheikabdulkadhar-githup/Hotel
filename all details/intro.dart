

import 'package:foodies/controller/buttons.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class welcome extends StatelessWidget {
  const welcome({super.key});

  @override
  Widget build(BuildContext context) {
    final h =MediaQuery.of(context).size.height;
    final w=MediaQuery.of(context).size.width;
    return Scaffold(
       body: Column(
        children: [
          Container(
             width: w,
             height: h*0.25,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("images/welcome.png"),
              fit: BoxFit.fill)
            ),
      
          ),
          SizedBox(height: 40,),
      
        Container(
             width: w,
             height: h*0.50,
              decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage("images/frontlook.png"),fit:BoxFit.fill)
            ),
          
        ),
         SizedBox(height: 50,),
      
         ElevatedButton(
        style: ElevatedButton.styleFrom(
      
          backgroundColor: Color.fromRGBO(255,120,0,1),
      
       ),
        onPressed: (){
          Get.to(()=> intro1());
      
        },
        child: Padding(
          padding: const EdgeInsets.only(top: 15,bottom: 15,left:50,right:50),
          child: Text("Let's Go -->",
          style: TextStyle(
          color:Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
                   ),
                   ),
        ),
       
       ),
       ], 
      ),



    );
  }
}



class intro1 extends StatelessWidget{
  const intro1({super.key});

  @override
  Widget build(BuildContext context) {
    final h =MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  child: Container(
                    height: h*0.61,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("images/intro1.png"),fit:BoxFit.fill),
                    ),
                    ),
                ),
                  Positioned(
                  left: 0,
                  right: 0,
                  bottom:0,
                    child: Container(
                    height: h*0.50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(255,120,0,1),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
                       ),
                       child:Column(
                        
                        children: [
                          SizedBox(height:30,),

                          Image(image: AssetImage("images/Transfer Document icon.png")),
                          SizedBox(height: 10,),
                        
                          Text("Order for Food",style: TextStyle(fontSize:32,fontWeight: FontWeight.bold,color: Colors.white),),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text("Choose from a wide selection of cuisines including South Indian, Chinese, Continental, and more—customized to your taste.",style: TextStyle(fontSize: 18,color: Colors.white),textAlign:TextAlign.justify,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 213, 51, 1),
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              

                            ],
                          ),
                          SizedBox(height: 20,),
                          
                          nextpage('/intro2'),
                          SizedBox(height: 10,),
                        ],
                       ),
                       ),
                  ),
                  Positioned(
                    right: 25,
                    top: h*0.52,
                    child: skippages(),
                    ),
              ],
            ),
          )
        ],
      ),
    );
  }


 
}





class intro2 extends StatelessWidget {
  const intro2({super.key});

  @override
  Widget build(BuildContext context) {
    final h=MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  child: Container(
                    height: h*0.61,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("images/intro2.png"),fit:BoxFit.fill),
                    ),
                    ),
                ),
                  Positioned(
                  left: 0,
                  right: 0,
                  bottom:0,
                    child: Container(
                    height: h*0.50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30)),
                      color: Color.fromRGBO(255,120,0,1),
                       ),
                       child:Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        
                        children: [
                          SizedBox(height: 30,),

                          Image(image: AssetImage("images/Vector.png")),
                             SizedBox(height: 10,),
                          Text("Easy Payment",style: TextStyle(fontSize:32,fontWeight: FontWeight.bold,color: Colors.white),),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text("Choose from multiple secure methods: UPI, debit/credit cards, cash on delivery,Gpay,Phone Pay or Paytm.",style: TextStyle(fontSize: 19,color: Colors.white),textAlign:TextAlign.center,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                 
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  
                                   color: const Color.fromARGB(255, 213, 51, 1),
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              

                            ],
                          ),
                          SizedBox(height: 3,),
                          
                          nextpage('/intro3'),
                          SizedBox(height: 10,)


                        ],
                       ),
                       ),
                  ),
                  Positioned(
                    right: 25,
                    top:h*0.52,
                    child:skippages(),
                  ),
                
                ],
            ),
          )
        ],
      ),
    );
  }
}



class intro3 extends StatelessWidget {
  const intro3({super.key});

  @override
  Widget build(BuildContext context) {
     final h=MediaQuery.of(context).size.height;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  child: Container(
                    height:h*0.61,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("images/inttro3.png"),fit:BoxFit.fill),
                    ),
                    ),
                ),
                  Positioned(
                  left: 0,
                  right: 0,
                  bottom:0,
                    child: Container(
                    height:h*0.50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(255,120,0,1),
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
                       ),
                       child:Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        
                        children: [
                          SizedBox(height: 30,),

                          Image(image: AssetImage("images/Vector-1.png")),
                          //Icon(Icons.file_copy,size: 40,color: Colors.white,),
                          Text("Fast Delivery",style: TextStyle(fontSize:32,fontWeight: FontWeight.bold,color: Colors.white),),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text("Our service ensures fast delivery, fresh ingredients, and hygienic packaging for a satisfying dining experience.",style: TextStyle(fontSize: 18,color: Colors.white),textAlign:TextAlign.justify,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              SizedBox(width:3,),
                              Container(
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 213, 51, 1),
                                  borderRadius: BorderRadius.circular(50)
                                ),
                              ),
                              

                            ],
                          ),
                          SizedBox(height: 3,),
                          nextpage('/login'),
                          SizedBox(height: 10,)


                        ],
                       ),
                       ),
                  ),
                  Positioned(
                    right: 25,
                    top: h*0.52,
                    child:skippages(),
                  ),
                  ],
            ),
          )
        ],
      ),
    );
  }
}

