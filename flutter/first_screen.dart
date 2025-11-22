import 'package:flutter/material.dart';
import 'package:flutter_one/home.dart';
import 'package:flutter_one/second_file.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  bool IsPassword= true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LogIn"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),


      body: Container(
        decoration: BoxDecoration(color: Colors.indigoAccent),
        child: Center(
          child: Card(
            color: Colors.white,
            child: SizedBox(
              height: 400,
              width: 400,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 40.0),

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
                    ElevatedButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Home(),));
                      print("login button pressed");
                    }, child: const Text("LogIn")),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                       const Text("don't have an account?"),
                        TextButton(onPressed: (){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SecondFile(),));
                          print("sign up pressed");
                        }, child: Text("Sign Up"))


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


    );

  }
}
/*Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.0, vertical: 40.0),
          child: Column(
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
              SizedBox(height: 25),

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


            ],


          ),


        ),


      ),*/
