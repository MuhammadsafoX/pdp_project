import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdp_academy/pages/auth/sign_up_page.dart';
import 'package:pdp_academy/pages/control/bnb_controller_page.dart';
import 'package:pinput/pinput.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  static const int _startSeconds = 60;
  late int timer;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    timer = _startSeconds;
    startTimer();
  }

  void startTimer() {
    _countdownTimer?.cancel();

    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer t) {
        if (timer == 0) {
          t.cancel();
        } else {
          setState(() {
            timer--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Center(child: Image.asset("pdp_logo.png")),

              const SizedBox(height: 32),

              Pinput(
                length: 4,
                autofocus: true,
                defaultPinTheme: PinTheme(
                  textStyle: GoogleFonts.poppins(
                    color: Colors.black,
                    fontSize: 20,
                  ),
                  height: 70,
                  width: 64,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Center(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    children: [
                      const TextSpan(text: "Send again after "),
                      TextSpan(
                        text: "($timer seconds)",
                        style: const TextStyle(
                          color: Color(0xff00B533),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Spacer(),

              SizedBox(
                height: 60,
                width: 2000,
                child: CupertinoButton(
                  borderRadius: BorderRadius.circular(14),
                  color: Color(0xff00B533),
                  child: Text(
                    "Verify",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  onPressed: () {
                    Get.to(BnbControllerPage());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
