import 'package:flutter/material.dart';
import 'package:flutter_one/first_screen.dart';

class SecondFile extends StatefulWidget {
  const SecondFile ({super.key});

  @override
  State<SecondFile> createState() => _State();
}

class _State extends State<SecondFile> {
  bool IsPassword=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sing Up"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        decoration: BoxDecoration(color: Colors.indigoAccent),
        child: Center(
          child: Card(
            color: Colors.white,
            child: SizedBox(
             height: 500,
              width: 400,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 40.0),

                  child: SingleChildScrollView(
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                    
                        TextField(
                          decoration: InputDecoration(
                            hintText: "please enter your email",
                            label: Text("email"),
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                    
                            helperText: "email@example.com",
                          ),
                        ),
                        // SizedBox(height: 25),
                    
                    
                        TextField(
                          obscureText: IsPassword,
                          decoration: InputDecoration(
                            hintText: "enter your password",
                            label: Text("password"),
                            prefixIcon: Icon(Icons.password),
                            suffix: IconButton(
                              onPressed: () {
                                setState(() {
                                  IsPassword = !IsPassword;
                                });
                              },
                              icon: IsPassword
                                  ? Icon(Icons.visibility)
                                  : Icon(Icons.visibility_off),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            helperText: "Asdf#1",
                    
                          ),
                    
                    
                        ),
                        TextField(
                          obscureText: IsPassword,
                          decoration: InputDecoration(
                            hintText: "confirm your password",
                            label: Text("password confirmation"),
                            prefixIcon: Icon(Icons.password),
                            suffix: IconButton(
                              onPressed: () {
                                setState(() {
                                  IsPassword = !IsPassword;
                                });
                              },
                              icon: IsPassword
                                  ? Icon(Icons.visibility)
                                  : Icon(Icons.visibility_off),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                    
                    
                          ),
                    
                    
                        ),
                        ElevatedButton(onPressed: (){
                          print("sign up button pressed");
                        }, child: const Text("Sign Up")),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            const Text("already have an account?"),
                            TextButton(onPressed: (){
                              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => FirstScreen(),));
                              print("login pressed");
                            }, child: Text("LogIn"))
                    
                    
                          ],
                        )
                    
                    
                      ],
                    ),
                  ),

                ),
              ),
            ),
          ),
        ),


      ),






    );








  }
}
