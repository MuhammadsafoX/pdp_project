import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:pdp_academy/pages/auth/verification_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool accepted = false;

  final phoneMask = MaskTextInputFormatter(
    mask: '+998 (##)-###-##-##',
    filter: {"#": RegExp(r'[0-9]')},
  );

  InputDecoration fieldDecoration({
    required String label,
    required String hint,
  }) {
    return InputDecoration(
      contentPadding: EdgeInsets.all(20),
      labelText: label,
      hintText: hint,
      hintStyle: GoogleFonts.poppins(
        color: Colors.grey.shade400,
        fontSize: 16,
      ),
      labelStyle: GoogleFonts.poppins(
        color: const Color(0xff121212),
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xff00B533)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Text(
                "Create an account",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Text(
                "Let’s help you set up your account,\nit won’t take long.",
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey,
                ),
              ),

              Spacer(),

              TextField(
                cursorColor: const Color(0xff00B533),
                decoration: fieldDecoration(
                  label: "First Name",
                  hint: "Enter First Name",
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                cursorColor: const Color(0xff00B533),
                decoration: fieldDecoration(
                  label: "Last Name",
                  hint: "Enter Last Name",
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                cursorColor: const Color(0xff00B533),
                keyboardType: TextInputType.phone,
                inputFormatters: [phoneMask],
                decoration: fieldDecoration(
                  label: "Phone Number",
                  hint: "+998 (__) ___-__-__",
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Checkbox(
                    value: accepted,
                    activeColor: const Color(0xff00B533),
                    onChanged: (v) {
                      setState(() => accepted = v!);
                    },
                  ),
                  Text(
                    "Accept terms & Condition",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: accepted
                      ? () {
                          Get.to(VerificationPage());
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff00B533),
                    disabledBackgroundColor: const Color(
                      0xff00B533,
                    ).withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Sign Up",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      "Or Sign in With",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),

              Spacer(),

              Center(
                child: Image.asset(
                  "google.png",
                ),
              ),

              const Spacer(),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    children: const [
                      TextSpan(text: "Don’t have an account? "),
                      TextSpan(
                        text: "Sign in",
                        style: TextStyle(
                          color: Color(0xff00B533),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
