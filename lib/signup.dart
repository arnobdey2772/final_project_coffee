import 'package:final_project_coffee/Profile.dart';
import 'package:final_project_coffee/auth/auth_service.dart';
import 'package:final_project_coffee/crud_operation/operation.dart';
import 'package:final_project_coffee/signin.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() {

    return Sign_up_State();


  }

}
class Sign_up_State extends State<Signup> {
  final supabase=Supabase.instance.client;

  final _Email_controller = TextEditingController();
  final _Password_controller = TextEditingController();
  final _confirm_password_controller = TextEditingController();
  final _Phone_controller = TextEditingController();
  final _name_controller=TextEditingController();

  final _location_controller=TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth_service=AuthService();//get auth_service

    void SignUp() async//LogIn after button pressed
        {

      final email=_Email_controller.text;
      final password=_Password_controller.text;
      final confirm_password=_confirm_password_controller.text;
      final name=_name_controller.text;
      final location=_location_controller.text;
      final Phone=_Phone_controller.text;

      if(password==confirm_password)
      {
        try{
          final response=await auth_service.signUpWithEmailPassword(email, password);
          final user=response.user;
          if (user==null)
            {
              throw Exception("not created");

            }
          final id=user.id;
          //final id=supabase.auth.currentUser!.id;
          print(id);
          await CrudOperation.insert_data(id,email, confirm_password, name, location,Phone);

          Navigator.push(context,MaterialPageRoute(builder: (context){return Profile();}));
        }
        catch(e){

          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error:$e")));
          print(e);

        }
      }
      else
      {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password is not matching")));
      }



    }
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: Colors.brown,
          ),

          Center(
            child: Column(
              children: [
                Expanded(
                    flex: 1,
                    child: SizedBox(height: 200,)),
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      color: Colors.white,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          Text("SignUp!!!",style: TextStyle(color: Colors.brown[900]),),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _Email_controller,
                            decoration: InputDecoration(
                                labelText: "Email",
                                prefixIcon: Icon(Icons.email),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),

                                )
                            ),
                          ),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _Password_controller,
                            decoration: InputDecoration(
                                labelText: "Password",
                                prefixIcon: Icon(Icons.lock),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                            ),
                          ),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _confirm_password_controller,
                            decoration: InputDecoration(
                                labelText: "Confirm Password",
                                prefixIcon: Icon(Icons.lock),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                            ),
                          ),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _name_controller,
                            decoration: InputDecoration(
                                labelText: "Name",
                                prefixIcon: Icon(Icons.person_rounded),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                            ),
                          ),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _Phone_controller,
                            decoration: InputDecoration(
                                labelText: "Phone",
                                prefixIcon: Icon(Icons.phone),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                            ),
                          ),
                          SizedBox(height: 10,),
                          TextField(
                            controller: _location_controller,
                            decoration: InputDecoration(
                                labelText: "Location",
                                prefixIcon: Icon(Icons.location_on),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                )
                            ),
                          ),
                          SizedBox(height: 20,),
                          ElevatedButton(
                      
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.brown[400],
                      
                              foregroundColor: Colors.white,
                              minimumSize: Size(200, 50),
                      
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: (){
                              SignUp();

                            }, child: Text("Sign Up"),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) => SignIn()),
                                  );
                                },
                                child: Text("Sign In",style: TextStyle(color: Colors.brown[600])),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}
