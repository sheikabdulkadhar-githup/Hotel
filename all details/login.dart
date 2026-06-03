
import 'package:flutter/material.dart';
import 'package:foodies/controller/buttons.dart';
import 'package:get/get.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';



class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }



final  email =TextEditingController();
final pass = TextEditingController();
bool visible=true;

Future<void> checkvalid(BuildContext context, String email, String password) async {
  try {

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/users.json');
    

    List<dynamic> users = [];
    if (await file.exists()) {
      final jsonString = await file.readAsString();
      users = json.decode(jsonString);
      print(users);
      
    }


    final matchedUser = users.firstWhere(
    
      (user) => user['email'] == email && user['password'] == password,
      orElse: () => null,
    
      
    );

    if (matchedUser == null) {
      
     Get.toNamed('/home');
    } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("INVAILD  Email or Password",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),
                  duration: Duration(seconds:3),
                  padding: EdgeInsets.all(15),
                 ),
    );
  }

  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(' Error: $e')),
    );
  }
}



class _loginState extends State<login> {
  @override
  Widget build(BuildContext context) {
    final h=MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,

      
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("images/bg.png"),fit: BoxFit.fill)
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child:Column(
            children: [
              SizedBox(height:h*0.1,),
               Text(
                "Login to your account.",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 5),
              Text(
                "Please sign in to your account",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("Email Address",style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),),
              ),
              SizedBox(height: 10),
              TextField(
                controller: email,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text("Password",style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                )),
              ),
              SizedBox(height: 10),
              TextField(
                controller: pass,
                obscureText: visible,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: "Password",
                  suffixIcon: IconButton(
                    onPressed: (){

                      setState(() {

                        visible=!visible;

                      });
                     },
                    icon:Icon(
                      visible?Icons.visibility_off : Icons.visibility
                    )),
                    border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text("Forgot password?", style: TextStyle(color: Colors.black,fontSize: 18)),
                ),
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {

                   if(email.text.isEmpty||pass.text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Field is empty.Please fill it.",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),),
                duration: Duration(seconds:3),
                padding: EdgeInsets.all(15),
               ),
              );
                            }
                 else{

              if( !isValidEmail(email.text) ){
                Get.snackbar('Invalid Email', 'Please enter a valid email address');
                return;

              }
              else{
                checkvalid(context,email.text.trim(),pass.text.trim());
              

              }


             }
              
               },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromRGBO(255,120,0,1),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text("Sign In", style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: Divider( thickness: 2,color: Colors.white,)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("Or sign in with", style: TextStyle(color: Colors.black,fontSize: 18)),
                  ),
                  Expanded(child: Divider(thickness: 2,color: Colors.white,)),
                ],
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  googleicon(),
                  facebookicon(),
                  appleicon(),
                ],
              ),
              SizedBox(height:20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      "Don't have an account?",
                      style: TextStyle(color:Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                          
                         ),
                  TextButton(
                    onPressed: () {
                      Get.toNamed('/singup');
                    },
                    child: Text(
                      "Register",
                      style: TextStyle(color:Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      decorationColor: Colors.black87
                      
                      
                      )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

              
              
              








