import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdp_academy/pages/auth/sign_up_page.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final phoneMaskFormatter = MaskTextInputFormatter(
    mask: '+998 (##) ###-##-##',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(
                flex: 2,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "pdp_logo.png",
                  ),
                ],
              ),

              Spacer(
                flex: 2,
              ),

              Text(
                "Hello,",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 40,
                ),
              ),

              SizedBox(
                height: 16,
              ),

              Text(
                "You are welcome",
                style: GoogleFonts.poppins(
                  color: Color(0xff121212),
                  fontSize: 24,
                ),
              ),

              SizedBox(
                height: 64,
              ),

              TextField(
                keyboardType: TextInputType.phone,
                inputFormatters: [phoneMaskFormatter],
                cursorColor: const Color(0xff00B533),
                style: GoogleFonts.poppins(
                  color: const Color(0xff121212),
                  fontSize: 16,
                ),
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff00B533)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  labelText: "Phone number",
                  hintText: "+998 (__) ___-__-__",
                  hintStyle: GoogleFonts.poppins(
                    color: Colors.grey.shade400,
                    fontSize: 16,
                  ),
                  labelStyle: GoogleFonts.poppins(
                    color: const Color(0xff121212),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),

              SizedBox(
                height: 32,
              ),

              SizedBox(
                height: 60,
                width: 2000,
                child: CupertinoButton(
                  borderRadius: BorderRadius.circular(14),
                  color: Color(0xff00B533),
                  child: Text(
                    "Sign In",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  onPressed: () {
                    Get.to(SignUpPage());
                  },
                ),
              ),

              SizedBox(
                height: 32,
              ),

              Row(
                children: [
                  SizedBox(
                    width: 48,
                  ),
                  Expanded(child: Divider()),
                  SizedBox(
                    width: 16,
                  ),
                  Text(
                    "Or Sign In Withs",
                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(child: Divider()),
                  SizedBox(
                    width: 48,
                  ),
                ],
              ),

              SizedBox(
                height: 32,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset("google.png")],
              ),

              SizedBox(
                height: 32,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Do not have an account yet?",
                    style: GoogleFonts.poppins(
                      color: Color(0xff121212),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    " Sign Up",
                    style: GoogleFonts.poppins(
                      color: Color(0xff00B533),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
