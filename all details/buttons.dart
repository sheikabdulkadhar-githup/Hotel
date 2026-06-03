
import 'package:flutter/material.dart';
import 'package:get/get.dart';
  



  TextButton skippages() {
    return TextButton(onPressed: (){

                    Get.toNamed('/login');

                  },
                  child:Text("skip",style: TextStyle(fontSize: 20,color:Colors.white,decoration:  TextDecoration.underline,decorationThickness: 2,decorationColor: Colors.white),),
                  
                   );
  }


  ElevatedButton nextpage(page) {
    return ElevatedButton(onPressed:(){  

      Get.toNamed(page);
       
      },
      child: Padding(
         padding: const EdgeInsets.only(top: 10,bottom: 10,left: 32,right: 25),
         child: Text("Next",style: TextStyle(fontSize:25,fontWeight: FontWeight.bold,color: Colors.black),),
         ));
  }



CircleAvatar back(page) {
    return CircleAvatar(
                  backgroundColor: Colors.white,
                  radius:23,
                  child: CircleAvatar(
                    backgroundColor: Color.fromRGBO(255,120,0,1),
                    radius:20,
                    child: IconButton(
                      onPressed:(){

                        Get.toNamed(page);

                        
                      
                      }, 
                      icon: Icon(Icons.arrow_back_rounded,size: 26,fontWeight: FontWeight.bold,color: Colors.white,))),
                      
                );
  }

   SnackbarController popup(String name) {
   return Get.snackbar(
                            '','',
                           snackPosition: SnackPosition.TOP,
                           backgroundColor:Color.fromRGBO(255,120,0,1),
                           colorText: Colors.white,
                           margin: EdgeInsets.all(10),
                           borderRadius: 12,
                           animationDuration: Duration(seconds:1),
                           forwardAnimationCurve: Curves.easeOutBack, 
                           reverseAnimationCurve: Curves.easeInOut, 
                           duration: Duration(seconds: 2),
                           icon: Icon(Icons.check_circle, color: Colors.white),
                           titleText: Text('Success',
                           style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            ),),
                            messageText: Text(
                          'Added to cart $name',
                            style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                         ),),
                          );
 }



Padding buildRow(left,right,button) {
    return Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 5),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  Text(left,style:TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                 if(button)...[
                  TextButton(onPressed: (){},
                  child: Text(right,style:TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.red)),)
                 ],
                 if(button==false)...[
                  
                  Text(right,style:TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
                 ]
                ],
              ),
            );
}

  
  GestureDetector appleicon() {
    return GestureDetector(
onTap: () {
},
child: Container(
  width: 50,
  height: 50,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: Colors.grey[200], 
    border: Border.all(
      color: const Color.fromARGB(255, 102, 94, 94),
      width: 2,),
  ),
  child: Center(
    child:Image(image:AssetImage("images/apple.png"),
    width: 30,
      height: 30,
      fit: BoxFit.fill,
    ),
  ),
),
);
  }

  GestureDetector facebookicon() {
    return GestureDetector(
onTap: () {
},
child: Container(
  width: 50,
  height: 50,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: Colors.grey[200], 
    border: Border.all(
      color: const Color.fromARGB(255, 102, 94, 94),
      width: 2,
    ),
  ),
  child: Center(
    child:Image(image:AssetImage("images/Facebook.png"),
    width: 30,
      height: 30,
      fit: BoxFit.fill,
    ),
  ),
),
);
  }

  GestureDetector googleicon() {
    return GestureDetector(
onTap: () {
},
child: Container(
  width: 50,
  height: 50,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: Colors.grey[200], 
    border: Border.all(
      color: const Color.fromARGB(255, 102, 94, 94),
      width: 2,
    )
  ),
  child: Center(
    child:Image(image:AssetImage("images/google.png"),
    width: 30,
      height: 30,
      fit: BoxFit.fill,
    ),
  ),
),
);
}