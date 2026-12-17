
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:totalx_project/screens/homePage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginPageState();
}

class _LoginPageState extends State<Loginpage> {
  static final Future<void> _googleSignInInit =
    GoogleSignIn.instance.initialize();

Future<void> signInWithGoogle() async {
  try {
    await _googleSignInInit;

    final GoogleSignInAccount googleUser =
        await GoogleSignIn.instance.authenticate();
        

    final GoogleSignInAuthentication googleAuth =
        googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

  if (!mounted) return;

Navigator.pushReplacement(
  context,
  MaterialPageRoute(
    builder: (context) => HomePage(),
  ),
);
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Google Sign-In failed: $e')),
    );

    debugPrint('Google Sign-In error: $e');
  }
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFFFAFAFA),
    body: SafeArea(
      child: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          height: 750,
          child: Stack(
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
                    color: const Color(0xFF333333),
                  ),
                ),
              ),

              // Welcome
          Positioned(
            top: 178,
            left: 116,
            right: 116,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Welcome',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    fontSize: 26,
                    height: 1.0,
                    color: Color(0xFF05609A),
                    letterSpacing: 0,
                  ),
                ),
            
                const Text(
                  'TOTAL-X',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                    height: 1.0,
                    color:   Color(0xFF05609A),
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
              // Main Image
              Positioned(
                top: 282.8,
                left: 31,
                right: 31,
                child: SizedBox(
                  width: 350,
                  height: 280,
                  child: Image.asset(
                   "asset/cards-and-ewallets-Photoroom.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // Continue With Google
              Positioned(
                top: 610,
                left: 16,
                right: 16,
                child: Container(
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
  debugPrint('Google button clicked!');

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Google button clicked!'),
    ),
  );

  signInWithGoogle();
},
             //    onTap: signInWithGoogle,
                    borderRadius: BorderRadius.circular(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:  [
                      SizedBox(
                        width: 24,height: 24,

                        child: Image.asset("asset/gooogle_logo.png")),
                        SizedBox(width: 10),
                        Text(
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
      ),
    ),
  );
}

}
