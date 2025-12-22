import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/forget_password_verify_otp_screen.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
class ForgetPasswordEmailVerify extends StatelessWidget {
  const ForgetPasswordEmailVerify({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
            const SizedBox(height: 150,),
                Text('Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
                  //color: Colors.grey
                ),

            const SizedBox(height: 10,),


                Text('A 6 digits OTP will be sent to your email address',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey
                  ),
                ),
                const SizedBox(height: 10,),

            TextFormField(
              decoration: InputDecoration(
                hintText: 'Email'
              ),
            ),
                
                const SizedBox(height: 30),
           FilledButton(onPressed: (){
             Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgetPasswordVerifyOtpScreen()));
           },
                    child: Icon(Icons.arrow_circle_right)),
                //Text('Forgate Password'),
                const SizedBox(height: 30),
                Center(
                  child: Column(
                    children: [
                      //TextButton(onPressed: _onTabForgetPassword, child: Text('Forgate password')),


                      //Text('Get Started With'),
                      RichText(text: TextSpan(
                          text: 'Already have an account ? ',
                          children:[
                            TextSpan(
                                text: 'Sighn In',
                                style: TextStyle(
                                  color:Colors.green,
                                  //fontWeight: FontWeight.bold,
                                )
                            )
                          ],
                          style: TextStyle(
                            color:Colors.black,
                            fontWeight: FontWeight.bold,
                          )
                      ),
                      ),
                    ],
                  ),
                ),


              ],
            ),
          )),
    );
  }
}
