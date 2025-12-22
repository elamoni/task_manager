import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../widgets/screen_background.dart';

class ForgetPasswordVerifyOtpScreen extends StatefulWidget {
  const ForgetPasswordVerifyOtpScreen({super.key});

  @override
  State<ForgetPasswordVerifyOtpScreen> createState() => _ForgetPasswordVerifyOtpScreenState();
}

class _ForgetPasswordVerifyOtpScreenState extends State<ForgetPasswordVerifyOtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              children: [
                const SizedBox(height: 150,),
                Text('PIN verification ',
                  style: Theme.of(context).textTheme.titleLarge,
                  //color: Colors.grey
                ),

                const SizedBox(height: 10,),


                Text('A 6 digits OTP sent to your email address',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey
                  ),
                ),
                const SizedBox(height: 10,),

                PinCodeTextField(
                  appContext: context,
                  length: 6,
                  keyboardType: TextInputType.number,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(5),
                    fieldHeight: 50,
                    fieldWidth: 40,
                    activeFillColor: Colors.white,
                    inactiveColor: Colors.grey,
                    selectedColor: Colors.green,
                  ),
                  animationDuration: Duration(milliseconds: 300),
                  backgroundColor: Colors.transparent,
                  enableActiveFill: true,
                  onCompleted: (v) {
                    print("Completed");
                  },
                  /*onChanged: (value) {
                    print(value);
                    setState(() {
                      currentText = value;
                    });
                  },*/
                  beforeTextPaste: (text) {
                    print("Allowing to paste $text");
                    //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                    //but you can show anything you want here, like your pop up saying wrong paste format or etc
                    return true;
                  },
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
