
import 'package:flutter/material.dart';

class Mobilenumberpage extends StatefulWidget {
  const Mobilenumberpage({super.key});

  @override
  State<Mobilenumberpage> createState() =>
      _MobilenumberpageState();
}

class _MobilenumberpageState extends State<Mobilenumberpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 52,
            left: 24,
            right: 24,
          ),
          child: SizedBox(
            width: double.infinity,
            height: 728,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header Row
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Log in',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        height: 22 / 16,
                        color: Color(0xFF161C2C),
                      ),
                    ),

                    Container(
                      width: 90,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEBF0FF),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: const Text(
                        'STEP 1 OF 2',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          height: 16 / 11,
                          letterSpacing: 0.6,
                          color: Color(0xFF100E09),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Phone Icon
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEBF0FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.phone_android,
                        size: 28,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Heading
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: const SizedBox(
                    width: 312,
                    height: 68,
                    child: Text(
                      'Enter your\nmobile number',
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                        fontSize: 28,
                        height: 34 / 28,
                        letterSpacing: -0.65,
                        color: Color(0xFF161C2C),
                      ),
                    ),
                  ),
                ),

SizedBox(width: 19,),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: const SizedBox(
                    width: 312,
                    height: 22,
                    child: Text(
                      'We’ll text you a 6-digit code to log in.',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 15,
                        height: 22 / 15,
                        letterSpacing: 0,
                        color: Color(0xFF4F596C),
                      ),
                    ),
                  ),
                ),
SizedBox(height: 50,),

Padding(
  padding: const EdgeInsets.all(8.0),
  child: const Text(
    'Mobile number',
    style: TextStyle(
      fontFamily: 'Inter',
      fontWeight: FontWeight.w600,
      fontSize: 14,
      height: 20 / 14,
      color: Color(0xFF161C2C),
    ),
  ),
),
const SizedBox(height: 8),

Center(
  child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
      width: double.infinity,
      height: 54,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF9AA6BA),
          width: 1,
        ),
      ),
    
      child: Row(
        children: [
    
          // Country code
          const Text(
            '+1',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF161C2C),
            ),
          ),
    
          const SizedBox(width: 8),
    
          // Dropdown arrow
          const Icon(
            Icons.keyboard_arrow_down,
            size: 14,
            color: Color(0xFF626D80),
          ),
    
          const SizedBox(width: 12),
    
          // Vertical divider
          Container(
            width: 1,
            height: 22,
            color: const Color(0xFFD9DDE5),
          ),
    
          const SizedBox(width: 12),
    
          // Number hint
          const Text(
            '(555) 000-0000',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 15,
              height: 22 / 15,
              color: Color(0xFF626D80),
            ),
          ),
        ],
      ),
    ),
  ),
),
const SizedBox(height: 12),

Center(
  child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to Verify Code page
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF100E09),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Send code',
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 15,
            height: 20 / 15,
            color: Colors.white,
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
