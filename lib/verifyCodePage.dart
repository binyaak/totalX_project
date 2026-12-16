
import 'package:flutter/material.dart';

class VerifyCodePage extends StatefulWidget {
  const VerifyCodePage({super.key});

  @override
  State<VerifyCodePage> createState() => _VerifyCodePageState();
}

class _VerifyCodePageState extends State<VerifyCodePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEBF0FF),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        'STEP 2 OF 2',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF0FF),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.chat_outlined),
                ),

                const SizedBox(height: 18),

                const Text(
                  'Enter verification code',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                   color: const Color(0xFF161C2C),
                  ),
                ),

                const SizedBox(height: 8),
RichText(
  text: const TextSpan(
    style: TextStyle(
      fontSize: 16,
      height: 1.4,
      fontWeight: FontWeight.w400,
    ),
    children: [
      TextSpan(
        text: 'We sent a 6-digit code to\n',
        style: TextStyle(
          color: Color(0xFF626D80),
        ),
      ),
      TextSpan(
        text: '+1 (•••) •••-0148.',
        style: TextStyle(
         color: const Color(0xFF161C2C),
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  ),
),
                const SizedBox(height: 14),

                const Text(
                  'Edit number',
                  style: TextStyle(
                    color: Color(0xFF3157B7),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  '6-digit code',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF161C2C),
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: List.generate(
                    6,
                    (index) => Expanded(
                      child: Container(
                        height: 54,
                        margin: const EdgeInsets.only(right: 7),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: index == 0
                                ? const Color(0xFF3157B7)
                                : const Color(0xFFBFC5CE),
                            width: index == 0 ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          maxLength: 1,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: const InputDecoration(
                            counterText: '',
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE9EDF5),
                      disabledBackgroundColor: const Color(0xFFE9EDF5),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Verify code',
                      style: TextStyle(
                        color: Color(0xFF626D80),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Center(
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF626D80),
                      ),
                      children: [
                        TextSpan(text: 'Didn’t get a code? '),
                        TextSpan(
                          text: 'Resend code',
                          style: TextStyle(
                            color: Color(0xFF3157B7),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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
