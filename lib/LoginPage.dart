
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginPageState();
}

class _LoginPageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        body: Stack(
          children: [
      
            // Login or create an Account
            Positioned(
              top: 72,
              left: 16,
              right: 0,
              child: Text(
                "Login or create an Account",
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  height: 1.0,
                  letterSpacing: 0,
                  color: const Color(0xFF333333),
                ),
              ),
            ),
      
            // Welcome
            Positioned(
              top: 178,
              left: 116,
              right: 116,
              child: SizedBox(
                width: 128,
                height: 68,
                child: Text(
                  'Welcome TOTAL-X'
            ,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    fontSize: 26,
                    height: 1.0,
                    letterSpacing: 0,
                    color: const Color(0xFF05609A),
                  ),
                ),
              ),
            ),
      
            // Main Image
            Positioned(
              top: 282.8,
              left: 31,right: 31,
              child: SizedBox(
                width: 298,
                height: 234.4,
                child: Image.asset(
                  'asset/image_main.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
      
            // Continue With Google
       /*     Positioned(
              top: 610,
              left: 16,right: 16,
              child: Container(
                width: 326,
                height: 48,
                decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    
                  
      color: const Color.fromRGBO(0, 0, 0, 0.4),
       
                    width: 1,
                    
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (context) {
                        return Dialog(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            child: const Text('Container'),
                          ),
                        );
                      },
                      
                    );
                  },
                /*  child:Center(
                    child: const Text(
                      'Continue With Mobile Number',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        height: 1.0,
                        letterSpacing: 0,
                        color: const Color.fromRGBO(0, 0, 0, 1),
                      ),
                    ),
                  ),*/
                  
                    
                  ),
                ),
              ),*/


              
// Continue With Google
Positioned(
  top: 610,
  left: 16,
  right: 16,
  child: Container(
    width: 326,
    height: 48,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
        color: const Color.fromRGBO(0, 0, 0, 0.4),
        width: 1,
      ),
    ),
    child: InkWell(
      onTap: () {
        // Google Sign-In action will be added here
      },
      borderRadius: BorderRadius.circular(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'G',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4285F4),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Continue With Google',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Colors.black,
            ),
          ),
        ],
      ),
    ),
  ),
),

            
            // Terms and Conditions
      
      Positioned(
        top: 674,
        left: 16,
        right: 16,
        child: Center(
      child: SizedBox(
        width: 328,
        height: 26,
        child: Opacity(
          opacity: 0.5,
          child: RichText(
            textAlign: TextAlign.left,
            text: const TextSpan(
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.w600,
                fontSize: 11,
                height: 1.0,
                letterSpacing: 0,
                color: Colors.black,
              ),
              children: [
                TextSpan(
                  text: 'By Continuing, I agree to TotalX’s ',
                ),
                TextSpan(
                  text: 'Terms and condition',
                  style: TextStyle(
                    color: Color(0xFF7B9BCB),
                  ),
                ),
                TextSpan(text: ' & '),
                TextSpan(
                  text: 'privacy policy',
                  style: TextStyle(
                    color: Color(0xFF7B9BCB),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
        ),
      ),
      
          ],
        ),
      ),
    );
  }
}
